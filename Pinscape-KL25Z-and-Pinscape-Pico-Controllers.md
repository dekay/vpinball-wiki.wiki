<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

## Pinscape KL25Z

The [Pinscape KL25Z](https://github.com/mjrgh/Pinscape_Controller) is mjr's first generation pinball controller based off of NXP's FRDM-KL25Z FRDM Development Board.

> [!CAUTION]
> The newest version of the FRDM-KL25Z development board **does not* have the onboard accelerometer used for sensing nudges that the older versions of the board had. If the board has a USB-C port, it will be the newer version. Either see if you can find older stock sporting the micro-USB connector or consider the [Pinscape Pico](#pinscape-pico).

### Prevent KL25Z from rebooting 

There's an issue that a default Pinscape board will reset every 10 seconds if the joystick output is not read. During this reset, keyboard events don't work.

On Windows, this reset can be disabled in the Pinscape Config Tool
- Open the PinscapeConfigTool.exe on your Windows PC.
- Go to the Settings menu.
- Locate and uncheck the Reboot on Disconnect (or Reset and Disconnect) option.
- Click "Program KL25Z" at the bottom of the window to save the changes to your board.

If you're on Linux or Mac and don't have access to Windows to run this tool, there is a workaround.

- Install the `python3-hid` and `joystick` packages. On Ubuntu 26.4, that looks like

```
sudo apt install python3-hid joystick
```

- Open a text editor and create a `disable_pinscape_reboot.py` script with the following contents.

```python
import time
import hid

# Replace the values below with the VID and PID of your Pinscape board
# Example from dmesg:
# [  171.788113] input: mjrnet Pinscape Controller as /devices/pci0000:00/0000:00:02.1/0000:05:00.0/usb1/1-1/1-1:1.0/0003:FAFA:00F7.0014/input/input35
VID = 0xFAFA
PID = 0x00F7

def send(dev, data):
    packet = [0x00] + data
    dev.write(packet)

def main():
    dev = hid.device()
    dev.open(VID, PID)

    print("Connected to Pinscape")

    # Config variable 12 = disconnectRebootTimeout
    # Set to 0 = disabled
    send(dev, [66, 12, 0, 0, 0, 0, 0, 0])
    print("Set disconnectRebootTimeout = 0")

    time.sleep(0.3)

    # Save config to flash and reboot
    # 65, 6, 1 = save, wait 1 second, then reboot
    send(dev, [65, 6, 1, 0, 0, 0, 0, 0])
    print("Config saved to flash. Board should not reboot anymore.")

    dev.close()

if __name__ == "__main__":
    main()
```

- Run this command to keep the board "listening":

`jstest /dev/input/by-id/usb-mjrnet_Pinscape_Controller_xxxxxxxxx-joystick`

- then in another terminal, run the `disable_pinscape_reboot.py` script:

`sudo python3 disable_pinscape_reboot.py`

## Pinscape Pico

The [Pinscape Pico](https://github.com/mjrgh/PinscapePico) is mjr's next generation pinball controller based off of Raspberry Pi's RP2040 microcontroller.

### TV On / Off Control using Linux

For anybody on Linux that might want to control the IR transmitter on a Pinscape Pico from a script to do something like control a playfield TV, here's how.
- [install hidapitester](<https://github.com/todbot/hidapitester>)
- figure out the code your remote sends for controlling your TV using the Pico's IR receiver and Windows GUI.

> [!IMPORTANT]
> The Pico uses its own custom IR encoding representation so the standard IR codes you'll find online won't work.

For an LG C2 used in this example the codes are
```
Power Toggle: 01.02.04FB08F7
Power On: 01.02.04FBC43B
Power Off: 01.02.04FBC53A
```
- Send codes using `hidapitester`. The 64 bit value at the end has to be expressed as little endian so those bytes have to be swapped when passing to `hidapitester`. Repeat the code three times to make sure the TV gets it. Use `-q` for quiet mode to suppress the script output. For example, to turn the TV on...
```
./hidapitester --vidpid fafa:eaeb --usagePage 6 --usage 0 -q -l 64 --open --send-output 4,0x13,0x01,0x02,0x3B,0xC4,0xFB,0x04,0x03 --close
```
and to turn it off
```
./hidapitester --vidpid fafa:eaeb --usagePage 6 --usage 0 -q -l 64 --open --send-output 4,0x13,0x01,0x02,0x3A,0xC5,0xFB,0x04,0x03 --close
```

In practice, using the Pico to turn the TV on and a logout script to turn the TV off works well assuming the TV is always connected to AC. This way the Pico can turn on the TV as soon as the power inputs to the Pico stabilize, and the script can turn off the TV without worrying about power to the Pico being lost before the code can be sent.

More on using hidapitester with the Pico can be found on [this gist](<https://gist.github.com/jsm174/d8711b7ea4af4501090f96f1db808202>)