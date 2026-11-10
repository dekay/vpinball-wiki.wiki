# The Housing
<img width="512" height="512" alt="548225a2-dbb6-4ef4-a804-7e6ae97882d1" src="https://github.com/user-attachments/assets/8580aada-8502-4f44-8460-a361d3726e40" />

I got this as a Gift from Chris [**bietekwiet** on Discord Virtual Pinball Chat] from Australia (a big Thank you in your Direction)

Don't ask for the STL, i do not have that and i will not get it.
This is just to show what can be done.

# Raspberry Pi Pico and Sensors for Plunger VL6180x and Nudge LIS3DH
<img width="512" height="512" alt="bd2c42d1-3023-4dbc-bb0f-b59675240fad" src="https://github.com/user-attachments/assets/e822010e-6a98-4e51-ada8-6487be306948" />

This is what we need, to realize a Pinscape Pico, using a Raspberry Pi Pico 2040. Other Sensors can be taken, but then you have to edit the Configuration (JSON) File. Before you buy any Sensor, check if they are supported by the Pinscape Pico.

!! The MMA8451 Gyro Sensor can be taken for Nudge, but keep attention that you get exactly this and and not a **MMA845x**, that Sensor is not supported !!

# The Wiring
<img width="1038" height="356" alt="Screenshot 2026-10-18 145625" src="https://github.com/user-attachments/assets/c78fa9d5-4fd1-4c12-bb2a-d341d89309d6" />
<img width="512" height="300" alt="IMG_3464" src="https://github.com/user-attachments/assets/66450e2f-7440-4bbd-ab0e-6fb196de2386" />


This way i connected the Sensors, Buttons and the Raspberry Pi Pico 2040. As you can see, there are unused GPIO, here you can connect additional Buttons, which have to be configure in the Config.json.

# The Software
<img width="512" height="300" alt="Screenshot 2026-10-18 150311" src="https://github.com/user-attachments/assets/42e763e4-618b-4fe2-88a4-1388e1aeb861" />

**The Firmwarepart:**
* You'll need the Flasher for the Pinscape Pico, it comes with the latest [Firmware](https://github.com/mjrgh/PinscapePico/releases)
* unblock and extract the Download
* start the Pinscape Pico Config Tool
* connect your Raspberry Pi Pico
* select "New Device Setup"
* drag'n drop the Firmware "PinscapePico-pico.uf2" on your new Device

**The Configuration:**
* You'll need a "Pinscape Pico Configuration", these Config Files are JSON Files
* here is the Config i used for my Pinscape Pi Pico
* i had to use xInput as Device-Config, other Configs where not recognised using my OnePlus Pad3, an iPad only recognises a Keyboard as Input Device, so attached Sensors do not work.

```
// Pinscape Pico Configuration
// Based on Starter Template - Copyright 2024, 2025 Michael J Roberts / BSD-3-Clause license / NO WARRANTY

{
    // ---------------------------------------------------------------------
    //
    // Basic device setup
    //

    // Unit identification
    id: {
        // Every configuration should have a unit number, to identify the device to DOF.
        unitNum: 1,

        // The unit name is just for display purposes, to help YOU tell your Pinscape Pico units apart.
        unitName: "Main Pico",

        // Emulated LedWiz ID.  This is for use by an LedWiz API emulator
        // on the PC host. Set this to 0 to disable emulation for this Pico.
        ledWizUnitNum: 1,
    },

    serialPorts: {
        // USB virtual COM port (CDC port). Set the terminal to 8 data bits, 1 stop bit, no parity, 115200 baud.
        usb: {
            logging: true,       // enable logging on this port
            console: {
                enable: true,    // enable the interactive command line on this port
                bufSize: 2048,   // buffer size for console output
            },
        },
    },

    logging: {
        filter: "error warning info config",
        bufSize: 8192,
        timestamps: true,
        typeCodes: true,
        colors: true,
    },


    // ---------------------------------------------------------------------
    //
    // USB virtual device setup.

    // HID keyboard interface.  Sends keyboard keystrokes to the PC.
    keyboard: {
        enable: false,
    },

    // HID gamepad interface.  Emulates a Windows gamepad
    
     gamepad: {
        enable: false,
        rx: "nudge.x",
        ry: "nudge.y",
        rz: "plunger.z0",
        x: "nudge.vx",
        y: "nudge.vy",
        z: "plunger.speed",
     },
     
    // Open Pinball Device HID.  Sends nudge, plunger, and button press information
    // via a dedicated, pinball-specific virtual device.
    openPinballDevice: {
        enable: false,
    },
    
     // XBox controller interface.  If enabled, this makes the Pico
    // emulate an XBox controller.  This is almost exactly like a
    // gamepad, but as explained in the gamepad section above, one or
    // the other might work better in your system depending on what game
    // software you're running.  Some games seem to have problems with
    // joysticks being present at all, and other games can't recognize
    // input from XBox controllers.
    //
    // One reason NOT to enable XBox input is that the left joystick and
    // some of the buttons will trigger activity on the Windows desktop
    // if you're running Windows 11.  Microsoft seemed to think it would
    // be cute to use your XBox controller to select programs to run,
    // and they thought it would be SO cute that they didn't provide
    // any way to turn it off.  For a virtual pinball controller that
    // maps the perpetually twitching accelerometer input to the joystick
    // axes, it'll look like there's a cat walking around your keyboard
    // randomly popping up the Start menu and launching programs.  So if
    // you're going to map the accelerometer, map it to the RIGHT axis,
    // which the Windows 11 desktop thankfully ignores.
    //
    // Note that it's perfectly okay to enable BOTH the regular gamepad
    // and the XBox gamepad.  Windows will just think you have two
    // gamepads.  However, I'm not sure every game will be as happy with
    // it as Windows is, since a lot of games just sort of merge all of
    // the joystick inputs together.  Even Visual Pinball does this, so
    // it can create problems if you have the accelerometer or plunger
    // inputs routed to more than one of the devices.
    //
    //
    xInput: {
        enable: true,
        xRight: "nudge.x",      // connect accelerometer X axis to the XBox right X axis
        yRight: "nudge.y",      // connect accelerometer Y to the XBox right Y axis
	xLeft: "plunger.z",     // connect IR-Sensor to the XBox left X axis
	
    //
    //
    //     // If you're using the ADS1115 to encode the JOYSTICK X/Y inputs
    //     // instead of the plunger input, you can connect the physical 
    //     // joystick axes to the USB gamepad RX and RY axes like so:
    //     //
    //     // xLeft: "ads1115[0]",   // ADS1115 channel 0 - "AIN1/AIN3"
    //     // yLeft: "ads1115[1]",   // ADS1115 channel 1 - "AIN2/AIN3"
    //     //
    //
    //     // As with the basic gamepad, button presses aren't configured
    //     // here.  Instead, the 'buttons' section, which describes how
    //     // your physical buttons are wired into the Pico, lets you
    //     // specify the action to execute when you press a physical
    //     // button.  One of the available actions is to generate a button
    //     // press on an XInput button.
    },


    // -------------------------------------------------------------------
    //
    // Buttons.  This section sets up the mappings between your
    // physical button input ports and the actions that the buttons
    // invoke.

    buttons: [
    
	// LEFT SIDE PINS
	// button
        { 
            source: { type: "gpio", gp: 0 },
            action: { type: "xInput", button: "l3" },  
        },
        // button
        { 
            source: { type: "gpio", gp: 1 },
            action: { type: "xInput", button: "r3" }, 
        },
        // button
        { 
            source: { type: "gpio", gp: 2 },
            action: { type: "xInput", button: "a" }, 
        },
        // button
        { 
            source: { type: "gpio", gp: 3 },
            action: { type: "xInput", button: "b" }, 
        },
        // button
        { 
            source: { type: "gpio", gp: 4 },
            action: { type: "xInput", button: "lb" }, 
        },
        // button
        { 
            source: { type: "gpio", gp: 5 },
            action: { type: "xInput", button: "rb" }, 
        },
        // button
        { 
            source: { type: "gpio", gp: 6 },
            action: { type: "xInput", button: "start" },     
        },
        // button
        { 
            source: { type: "gpio", gp: 7 },
            action: { type: "xInput", button: "back" },   
        },
        // button
        { 
            source: { type: "gpio", gp: 8 },
            action: { type: "xInput", button: "x" }, 
        },
        // button
        { 
            source: { type: "gpio", gp: 9 },
            action: { type: "xInput", button: "y" },  
        },
        // button
        { 
            source: { type: "gpio", gp: 10 },
            action: { type: "xInput", button: "up" },    
        },
	// button
        { 
            source: { type: "gpio", gp: 11 },
            action: { type: "xInput", button: "down" },     
        },
        // button
        { 
            source: { type: "gpio", gp: 12 },
            action: { type: "xInput", button: "left" },     
        },
	// button
        { 
            source: { type: "gpio", gp: 13 },
            action: { type: "xInput", button: "right" },    
        },
	// button
        { 
            source: { type: "gpio", gp: 14 },
            action: { type: "xInput", button: "xbox" },     
        },
	// spare
        {
            source: { type: "gpio", gp: 15 },
            action: { type: "key", key: "+" },     
        },
        
	// RIGHT SIDE PINS
	// spare
        { 
            source: { type: "gpio", gp: 19 },
            action: { type: "key", key: "3" },     
        },
        // spare
        { 
            source: { type: "gpio", gp: 20 },
            action: { type: "key", key: "4" },     
        },
    ],


    // -------------------------------------------------------------------
    //
    // Nudging through LIS3DSH accelerometer chip 
    
    nudge: {
      x: "+X",              // map the chip's X axis to Pinscape's nudge X axis
      y: "+Y",              // map the chip's Y axis to Pinscape's nudge Y axis
      z: "+Z",              // map the chip's Z axis to Pinscape's nudge Z axis
    },

    lis3dsh: {
     i2c: 1,        // which I2C unit you're using - 0 if you connected the device to I2C0 pins, 1 for I2C1 pins
     addr: 0x1e,    // the chip's I2C address - 0x1d if you connected "A" (SA0) to GND, 0x1e if you connected it to 3V3 OUT or left it unconnected
     interrupt: 28, // the GPIO port number where you connected the INTERRUPT (INT or INT1) pin - OMIT IF NOT CONNECTED
     gRange: 2,     // the "g" range to select - 2 selects +/- 2g, which is the most sensitive setting, and usually the best for virtual pinball
    },


    // -------------------------------------------------------------------
    //
    // Plunger through vl6180x A/D converter chip
    
    plunger: {
        enable: true,
	source: "vl6180x",    // source sensor type; usually inferred automatically from available sensors
        autoZero: false,       // enable auto-zeroing; only applies to quadrature sensors, ignored otherwise
        //autoZeroTime: 5000,   // time in milliseconds for auto-zeroing; plunger must be stationary this long to auto-zero
    },

    vl6180x: {
         i2c: 0,              // I2C bus number, 0 for I2C0, 1 for I2C1
         chipEnable: 22,
         interrupt: 21,
    },

    // -------------------------------------------------------------------
    //
    // Hardware setup: I2C bus
    
    // I2C bus with vl6180x A/D Coverter for plunger
    i2c0: {
        sda: 16,
        scl: 17,
        speed: 400000,
	pullup: true,    // enable the Pico's internal pull-up resistors on SDA and SCL
    },
    
    // I2eC bus with LIS3DH Accelerometer for nudging
    i2c1: {
      sda: 26,         // the GPIO port number where you connected the chip's SDA pin
      scl: 27,         // GPIO port connected to the chip's SCL pin
      speed: 400000,   // bus speed - most chips operate at 400000
      pullup: true,    // enable the Pico's internal pull-up resistors on SDA and SCL
    },
}

```

# Checking the Functions
<img width="512" height="300" alt="Screenshot 2026-10-18 153153" src="https://github.com/user-attachments/assets/eb77f906-b6f7-4edb-a0c6-1503966d25bf" />

Select the Buttons TAB to test the attached Buttons - in my Configuration, i have connected 8 Buttons 2X Flipper, 2x Magna, Coin, Start, Launch Ball and Exit

<img width="512" height="300" alt="Screenshot 2026-10-18 153217" src="https://github.com/user-attachments/assets/e7d22b28-6051-4739-8687-19beb53eac4b" />

Select the Nudge Tab to check the Nudge Function - once your PinPad is assembled, you should Center your Sensor

<img width="512" height="300" alt="Screenshot 2026-10-18 153238" src="https://github.com/user-attachments/assets/3168615c-3d52-409e-9bc8-02b1c8024706" />

Select the Plunger Tab to check the Plunger Function - once your PinPad is assembled, you should Calibrate your Sensor

# The Assembly
<img width="512" height="900" alt="b2e4fdbe-150c-4f04-b2a0-5fff846a7dbb" src="https://github.com/user-attachments/assets/de0c6919-89af-45bb-a2f7-e9c4d6fb8733" />

# Ready to play
<img width="512" height="900" alt="IMG_3439" src="https://github.com/user-attachments/assets/51535eb9-8f4f-428b-b0c1-21f23c90459d" />




Thanks go to DeKay, to figure out some Issues in the Configuration and Wiring











