<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

## Table of Contents
- [Pinscape Pico](#pinscape-pico)
  - [Nudge & Plunger](#nudge--plunger)
    - [Nudge & Plunger Setup](#nudge--plunger-setup)
    - [Nudge & Plunger Settings](#nudge--plunger-settings)
  - [Using xInput](#using-xinput)
  - [TV On / Off Control using Linux](#tv-on--off-control-using-linux)
  - [Sending a Key Event When Coin Door Opens & Closes](#sending-a-key-event-when-coin-door-opens--closes)
  - [Debouncing Switches](#debouncing-switches)
- [Pinscape KL25Z](#pinscape-kl25z)
  - [Prevent KL25Z from rebooting](#prevent-kl25z-from-rebooting)

## Pinscape Pico

The [Pinscape Pico](https://github.com/mjrgh/PinscapePico) is mjr's next generation pinball controller based off of Raspberry Pi's RP2040 microcontroller.

### Nudge & Plunger

#### Nudge & Plunger Setup

> [!WARNING]
> The Pinscape Pico `openpindev` interface in 10.8.1+ was broken on Windows prior to 2026-07-24 and on Linux / Mac prior to 2026-11-09. Make sure you are using a newer build if you want to use this interface (recommended for better performance) vs the `gamepad` (next best) or `xinput` interfaces.

The 10.8.1+ versions of VPinball support simultaneous position and speed inputs for the plunger and simultaneous velocity and acceleration inputs for nudge. The setup on the Pico is in turn a bit tricky because [the example configuration templates in mjr's repository](https://github.com/mjrgh/PinscapePico/tree/main/GUIConfigTool/ConfigTemplates) don't show an example of how to configure the Pico for this capability. So what we need to do is dive into [the Pico's JSON Configuration Reference](http://mjrnet.org/pinscape/PinscapePico/Help/JSONConfigRef.htm). Specifically, we'll show how to wire the nudge and plunger into the `gamepad` section of the Pico's json config file that looks like this:

```json
     gamepad: {
        enable: boolean,
        rx: string,
        ry: string,
        rz: string,
        slider1: string,
        slider2: string,
        x: string,
        y: string,
        z: string,
     },
```

But what are the valid `string` values and what goes where?  That's where [the gamepad section of the json docs comes in](http://mjrnet.org/pinscape/PinscapePico/Help/JSONConfigRef.htm#gamepad.x), where it shows all possible values.

> "lis3dh.temperature", "lis3dh.x", "lis3dh.y", "lis3dh.z", "lis3dsh.temperature", "lis3dsh.x", "lis3dsh.y", "lis3dsh.z", "mc3416.x", "mc3416.y", "mc3416.z", "mxc6655xa.temperature", "mxc6655xa.x", "mxc6655xa.y", "mxc6655xa.z", "nudge.vx", "nudge.vy", "nudge.vz", "nudge.x", "nudge.y", "nudge.z", "null", "pico_adc", "pico_adc[0]", "pico_adc[1]", "pico_adc[2]", "pico_adc[3]", "plunger.sensor", "plunger.speed", "plunger.z", "plunger.z0"

The approach we'll take here requires you to have a `plunger` and `nudge` section configured elsewhere in your json file. We'll put the nudge settings on the x & y axis of the gamepad and the plunger on the z axis.

```json
     gamepad: {
        enable: true,
        rx: "nudge.x",
        ry: "nudge.y",
        rz: "plunger.z0",
        x: "nudge.vx",
        y: "nudge.vy",
        z: "plunger.speed",
     },
```

All of this translates to
- enable the gamepad emulation on the Pinscape Pico
- put the side nudge `x` and front nudge `y` acceleration values on the gamepad `rx` and `ry` axis
- put the plunger `z0` position on the gamepad `rz` axis
- don't use the sliders
- put the side nudge `vx` and front nudge `vy` velocity values on the gamepad `x` and `y` axis
- put the plunger `speed` value on the gamepad `z` axis

> [!IMPORTANT]
> Each sensor reading has to connect to a *different* axis on the gamepad. When you get into VPX to configure the nudge and plunger inputs, you'll specify each axis once and only once. *However*, which sensor reading maps to which gamepad axis in the json file is arbitrary and up to you.

> [!WARNING]
> At time of writing (late September 2026), there appears to be [a bug in VPX's reworked plunger code](https://github.com/vpinball/vpinball/issues/4055) where it behaves strangely if both position *and* velocity inputs are specified. If you can't get this to work, try changing the plunger `Velocity sensor` input to `Unmapped` and see if that helps out in the meantime.

Admittedly there is some confusing stuff here because the nomenclature used by mjr in the json definition isn't consistent. For example...
- nudge velocities are `vx` and `vy` but the corresponding plunger reading is `speed` instead of `vz`
- nudge accelerations are `x` and `y` rather than `ax` and `ay`. This is probably because the accelerometer sends processed acceleration values

You might also be wondering about the use of `plunger.z0` instead of `plunger.z` that you'll come across in [the example configuration templates](https://github.com/mjrgh/PinscapePico/tree/main/GUIConfigTool/ConfigTemplates). That's because mjr recommends the use of `z0` for those programs (like VPX 10.8.1+) that can process plunger position and speed inputs at the same time. From [the GUI Config Tool's help file](https://github.com/mjrgh/PinscapePico/blob/main/GUIConfigTool/Help/PlungerCal.htm)...

> *For newer programs that support the Pinscape Plunger Speed Axis input, use Z0 for the position axis.  Simulators that accept the speed input don't have to attempt the hopeless task of inferring the speed from the position reports alone, since they get the true speed directly from the device.  They therefore don't need any special processing in the position reports to help them calculate the speed, so they can handle the instantaneous position reports of the Z0 input.*

Once the Pico setup is complete, you'll need to fire up VPinball and bring up the LiveUI menu with `F12`.

#### Nudge & Plunger Settings

> [!TIP]
> These setup instructions also work for the KL25Z-based Pinscape controller.

> [!IMPORTANT]
> These setup instructions can be followed for the most part for other controllers as well. If you are following these instructions for a non-Pinscape controller like the PinOne, it **does not** support sending velocity information over USB. If that's the case, leave the velocity sensors as `unmapped` and VPinball will calculate the velocity for you. The Arnoz Dudescab *does* support this ([reference](<https://discord.com/channels/652274650524418078/725345929477226506/1567226841427742772>)).

> [!IMPORTANT]
> These instructions need to be updated for the `Openpinballdevice` interface, which should be used vs. `gamepad` when available for the better performance it offers.

To add the nudge sensor, select `Nudge & Tilt Settings` and `Add a new nudge sensor`. This screenshot shows a setup with a nudge sensor already added.

![Adding A Nudge Sensor](img/settings/AddNudgeSensor.jpg)

Next, fill in the screen as shown for the side and front acceleration sensors. Note the following:
- Specify the `Nudge Sensor Type`
  - Select `Cabinet Sensor` if you have a tradition four legged pincab that springs back to its original position when nudged
  - Select `Intent Sensor` if you have something like a PinOne Mini or a VirtuaTilt X-Arcade controller that can move around on a table and does not necessarily return to  its original position when nudged
- `Cabinet Sensor` only: You want `Cabinet Weight` to be as close as you can get it. This value is important so don't leave it at the default `1 kg` unless your cabinet is actually a cigar box. Note that `Cabinet Weight` won't be shown if you specified `Intent Sensor` above.
- You want the four Acceleration and Velocity sensors to be on **different** inputs. **Do not** make the mistake of putting the Acceleration and Velocity inputs both on the same axis, like putting both on "Left Stick X". Each of the four values are different from each other and are represented on a different axis. The sensor selections are implemented as drop down lists. If your lists are empty, VPinball isn't recognizing the sensor for some reason.
- You want to almost certainly use a `Sensor Unit` of `2 Gravity` for the side and front Acceleration sensors. The Pinscape Pico and most other vendors have accelerometers set up for this value. The exception *might* be the original Pinscape board. It supports 1G but it scales down to that in software, so it is best to set its firmware to use the 2G range and use that same value on this screen.
- Leave the `Unit scale` for Acceleration alone. It is automatically set to the proper value when you select the `Sensor unit`. For a value of `2 Gravity`, the `Unit Scale` will calculate to 2 * 9.80665 m/s^2 = 19.613 m/s^2
- You want to almost certainly use a `Sensor Unit` of `0.2048 m/s [Pinscape nudge velocity]` for the side and front Velocity sensors. That value is baked into the Pinscape's design.
- Leave the `Unit scale` for Velocity alone. It is automatically set to the proper value when you select the `Sensor unit`.
- Leave all other values at their default, at least to start with.

![Nudge Sensor Settings](img/settings/NudgeSettings.jpg)

To add the plunger sensor, select `Plunger Settings` and `Add a new plunger sensor`. This screenshot shows a setup with a plunger sensor already added.

![Adding A Plunger Sensor](img/settings/AddPlungerSensor.jpg)

Next, fill in the screen as shown for the Position and Velocity sensors. Note the following:
- You want the two Position and Velocity sensors to be on **different** inputs. **Do not** make the mistake of putting the Position and Velocity inputs both on the same axis, like putting both on "Left Trigger". The two values are different from each other and are represented on different axes. The sensor selections are implemented as drop down lists. If your lists are empty, VPinball isn't recognizing the sensor for some reason.
- Start with a `Unit Scale` of 1 for the Position sensor.
- You want to almost certainly use a `Sensor Unit` of `12.5 p.u/s [Pinscape plunger velocity]` for the Velocity sensor. That value is baked into the Pinscape's design.
- Leave the `Unit scale` for Velocity alone. It is automatically set to the proper value when you select the `Sensor unit`.
- Leave all other values at their default, at least to start with.

![Plunger Sensor Settings](img/settings/PlungerSettings.jpg)

Once your Nudge and / or Plunger are setup, you'll see their values plotted in a graph over their respective settings page. Nudge the cabinet and take shots with the plunger to make sure you don't have something like Acceleration swapped with Velocity for nudging, or Velocity swapped with Position for the plunger.

### Using xInput

Using the HID gamepad interface to emulate nudge & plunger and the HID keyboard interface to emulate button presses works well for most users. However, it seems that some mobile devices won't recognize the Pico when configured as such so it becomes necessary to use the xInput HID interface for both functions instead. The xInput interface doesn't have great examples of how this is done so The Wiki to the rescue.

The first thing you probably want to do is disable the keyboard and gamepad interfaces within the Pico's json configuration.

```
    // HID keyboard interface.  Sends keyboard keystrokes to the PC.
    keyboard: {
        enable: false,
    },

    // HID gamepad interface.  Emulates a Windows gamepad
    
     gamepad: {
        enable: false,
     },
```

Next you'll want to configure the `xInput` section for the nudge and plunger setup. A configuration equivalent to that in the previous section for these two devices would look like this:

```
    xInput: {
        enable: true,
        xLeft: "nudge.x",               // connect accelerometer X axis to the XBox left X axis
        yLeft: "nudge.y",               // connect accelerometer Y to the XBox left Y axis
        leftTrigger: "plunger.z0",      // connect plunger position to the XBox left trigger
        xRight: "nudge.vx",              // connect accelerometer X axis to the XBox right X axis
        yRight: "nudge.vy",              // connect accelerometer X axis to the XBox right Y axis
        rightTrigger: "plunger.speed",  // connect plunger velocity to the XBox right trigger
     },
```

Review the previous section for a detailed description of what all these settings mean. If you don't have a nudge sensor or don't have a plunger sensor, just leave those corresponding lines out.

As stated in the mjr example templates, button presses aren't configured in the `xInput` section. That is done instead in the `buttons` section of the json. Assuming you are wiring the buttons directly into the Pico's GPIO pins, the `buttons` json section would look like this.

```
    buttons: [
        { 
            source: { type: "gpio", gp: 0 },
            action: { type: "xInput", button: "l3" },  
        },
        { 
            source: { type: "gpio", gp: 1 },
            action: { type: "xInput", button: "r3" }, 
        },
        // And so on for the rest of the buttons
    ],
```

This is relatively self explanatory: `gpio` means the button is connected directly to the Pico's GPIO pin, `gp` is the GPIO number of that pin (**not** the physical pin number) for `type: "xInput"`. The only part that needs some clarity are the button names, and mjr's [JSON Configuration Reference docs](http://mjrnet.org/pinscape/PinscapePico/Help/JSONConfigRef.htm#buttons.action.type=xInput.button) come to the rescue once again. The button name can be...

> One of: "a", "b", "back", "down", "l3", "lb", "left", "r3", "rb", "right", "start", "up", "x", "xbox", "y"

This means you are limited to a maximum 15 possible button definitions, but that should still be ample for most users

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

### Sending a Key Event When Coin Door Opens & Closes

Many cabs have a coin door switch that is normally closed (NC) when the door is shut. VPinball likes the `End` keyboard key sent once when the coin door opens and again when the coin door closes. This can be configured in the Pico's JSON config as follows (Reference: [VPForums post](https://www.vpforums.org/index.php?showtopic=57486))

```json
{
    type: "pulse",
    source: { type: "74hc165", chip: 1, port: "E", debounceTimeOff: 10000, debounceTimeOn: 10000, lowPassFilterRiseTime: 50, lowPassFilterFallTime: 50 },// Button header input pin #13
    action: { type: "key", key: "end", },
},
```

The key here is the `pulse` setting that doesn't care about the state of the switch (Closed or Open) but on the transition between the two. Change the `type`, `chip`, and `port` settings appropriate for the wiring of your switch.

### Debouncing Switches

You might find that some of your switches sometimes act as they've been pressed more than once. For example, you select "Start" and it acts like you've pressed it twice for a two player game. That can be fixed by messing with the `debounceTimeOn` and `debounceTimeOff` parameters in the json config for that button. For example...

```json
        // Button #4
        {   // This switch seems noisy so adjust its debounce time up from the 1500 / 1000 microsecond default
            source: { type: "74hc165", chip: 0, port: "H", active: "low", debounceTimeOn: 5000, debounceTimeOff: 4000},
            action: { type: "key", key: "1" },     // "1" = Start button
        },
```

Change the `type`, `chip`, and `port` settings appropriate for the wiring of your switch.

## Pinscape KL25Z

The [Pinscape KL25Z](https://github.com/mjrgh/Pinscape_Controller) is mjr's first generation pinball controller based off of NXP's FRDM-KL25Z FRDM Development Board.

> [!CAUTION]
> The newest version of the FRDM-KL25Z development board **does not** have the onboard accelerometer used for sensing nudges that the older versions of the board had. If the board has a USB-C port, it will be the newer version. Either see if you can find older stock sporting the micro-USB connector or consider the [Pinscape Pico](#pinscape-pico).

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
