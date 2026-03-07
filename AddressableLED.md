<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

# Addressable LED Setup in VPinball

## Table of Contents
- [Addressable LED Controllers](#controllers)
  - [Wemos D1 Mini](#wemosd1)
  - [Wemos S2 Mini](#wemoss2)
  - [PJRC Teensy](#teensy)
- [Addressable LED Configuration](#aledconfig)
  - [Configuration Files](#configfiles)
  - [Windows Specific Configuration Details](#windowsspecific)
  - [Linux / Mac Specific Configuration Issues](#linuxmacspecific)
- [LED Matrix Setup](#ledmatrixsetup)
  - [LED Matrix Support Files](#matrixsupportfiles)
  - [LED Matrix LED Arrangement](#ledmatrixarrangement)
  - [Setting up LED Matrices in the DOF Config Tool](#sdmatrixsetupindof)
- [HD LED Matrix Setup](#hdmatrixsetup)
  - [HD vs Standard Density Matrices](#hdvsstandard)
  - [Setting Up HD Matrices in Your `cabinet.xml` File](#hdmatrixincabxml)
- [Troubleshooting](#troubleshooting)
- [Tips and Tricks](#tipsandtricks)

<a name="controllers"></a>
## Addressable LED Controllers

The control of Addressable LEDs is offloaded from the primary pincab controllers (Pinscape, Pinscape Pico, Dudescab, etc) to inexpensive microcontrollers loaded with firmware dedicated to the task. These include:
- the Wemos D1 Mini: lowest price. Performs well but animations on HD LED Matrices may lag.
- the Wemos S2 Mini: a fraction more expensive than the D1 Mini but has higher performance ([Reference](https://discord.com/channels/652274650524418078/652363626547642420/1396541977071456386)).
- the PJRC Teensy: most expensive but highest performance. This and the S2 Mini should be preferred for Pincabs using HD LED Matrices.

You'll find these microcontrollers built into products from [PJRC](https://www.pjrc.com/store/octo28_adaptor.html), [Cleveland Software Designs](https://www.clevelandsoftwaredesign.com) and [the Arnoz Shop](https://shop.arnoz.com/en/) if you'd prefer somebody else do all the soldering.

> [!IMPORTANT]
> Just because a device is advertised as being able to control LED's doesn't necessarily mean that it can control *addressable* LEDs. For example, devices like [Cleveland Software Design's PinOne](https://www.clevelandsoftwaredesign.com/pinball-parts/p/pinone-control-board), [GroovyGameGear's LED-Wiz](https://groovygamegear.com/webstore/index.php?main_page=product_info&products_id=239), [mjr's PinScape Pico](https://github.com/mjrgh/PinscapePico), and [Dudes Cab + Walter / Moslight from the Arnoz shop](https://shop.arnoz.com/en/3-vpin) are able to drive individual LEDs only.

<a name="wemosd1"></a>
### Wemos D1 Mini

The Wemos D1 Mini has been produced in a number of versions over the years. There are also many clones of it available built with different components, colors, flash memory sizes, and silkscreen markings. The V4 version is the newest one at time of writing and features a USB-C port. The previous V3 version with its micro USB port is still readily available if that is your preference. The important thing to know is that they are all based on the ESP8266 microcontroller and their pinouts are all compatible. The extra memory and external antenna features provided by the Wemos D1 mini Pro are unnecessary in this application: a standard Wemos D1 mini with 4MB of flash and on-board antenna will do the job just fine and will do it cheaper.

The LED string connections to a bare D1 Mini are shown in this modified image from [Random Nerd Tutorials](https://randomnerdtutorials.com/esp8266-pinout-reference-gpios/). Beware of incorrect pinouts like [this one at microcontrollerslab.com](https://microcontrollerslab.com/esp8266-pinout-reference-gpio-pins/) that show the `WAKE`, `SCLK`, etc pins shifted up a row starting at `ADC0`.

<p align="center">
<img src="img/dof/WemosD1Connections.jpg" width="600">
</p>

The Wemos D1 Mini can drive up to eight separate LED strings. The mapping of each string to physical Wemos D1 Pin to  DOF Port number is shown in the table below. Note the following:
- "DOF Port Number" is the Port number label in the [DOF Config Tool](https://configtool.vpuniverse.com/app/home). The numbers increment by three because each LED string logically uses one port per R, G, and B channel.
- the LED String #'s and the Wemos Pin #'s are not in order
- The D0 output on the Wemos is *not* used for driving LEDs. It is used for the test button input from the [PINMOS from the Arnoz shop](https://shop.arnoz.com/en/adressable-led/2-pinmos.html)
- the D4 output is shared with the blinking activity LED on the Wemos. You would need to disable the activity LED within the firmware and recompile it to use it properly. Otherwise the first LED of the strip will blink.

| LED String # | Wemos Pin | DOF Port Number |
| :---: | :---: | :---: |
| 1 | D5 | 1 |
| 2 | D6 | 4 |
| 3 | D7 | 7 |
| 4 | D8 | 10 |
| 5 | D1 | 13 |
| 6 | D2 | 16 |
| 7 | D3 | 19 |
| 8 | D4 | 22 (requires firmware change for proper use. See above.) |

The firmware for the Wemos D1 controller is open source and [available on Github](https://github.com/Vroonsh/PincabLedStrip) if your are interested in checking it out or want to flash the firmware directly using the Arduino toolchain. Pay particular attention to [these settings](https://github.com/Vroonsh/PincabLedStrip/blob/master/wemos%20arduino%20settings.jpeg) when flashing the firmware.

> [!IMPORTANT]
> You will have a choice of four firmwares to flash to the Wemos if you are using the [Arnoz Tiny Tools](https://shop.arnoz.com/laboratoire/2022/10/14/arnoz-tiny-tools-dl/) ([Google Translated version](https://shop.arnoz.com/laboratoire/2022/10/14/arnoz-tiny-tools-dl/)) for this. You'll want to use the `WemosD1MPLedstripController_ARNOZ_WS2812B_GRB.bin` version.

<a name="wemoss2"></a>
### Wemos S2 Mini

There are two possible firmwares that can be used on the Wemos S2 Mini. If you are using [Cleveland Software Design's Addressable LED Controller](https://www.clevelandsoftwaredesign.com/pinball-parts/p/addressable-led-controller), it comes preflashed with their custom firmware. If you need to update that firmware or if you got your Wemos S2 Mini from somewhere else, you can use [their updater tool](https://github.com/philipellisis/wemos-configurator/releases) available on Github.

The firmware for the [Wemos D1 controller](https://github.com/Vroonsh/PincabLedStrip) *should* also work on the S2 but that has not been well tested as of yet ([Reference](https://discord.com/channels/652274650524418078/652363626547642420/1397235463546470471)).

TBD Not sure if the Arnoz Configurator and the CSD Configurator are interchangeable with the two different firmwares.

TODO Finish

<a name="teensy"></a>
### PJRC Teensy

> [!IMPORTANT]
> The Teensy firmware is set for `RGB` color ordering internally, and because the WS2812/13/15 used in addressable LED strips and matrices are `GRB` chipsets, it has to be setup correctly in the cabinet. That means that whenever you are using a Teensy with these LEDs and have a choice between `RGB` and `GBR` (e.g. Arnoz Tiny Tools firmware selection, Arnoz Tiny Tools Cacabinet Configurator), be sure to select `GRB`. Otherwise things won't work. WOTW has more on this [here](https://www.youtube.com/watch?v=aLG98s1qqsU&t=470s).
>
> The WeMos firmwares don't have this restriction. They are compiled with the correct internal color ordering for each version of LED chipset, so `RGB` can be be specified in firmware selection and configuration tools if you like. Just be consistent with the ordering between the two (e.g. use `RGB` firmware and specify `RGB` in the `cabinet.xml` configuration tools.

The firmware for Teensy Versions 3.1 and 3.2 is open source and available on Github if you are interested in checking it out or [want to flash the firmware directly using the Arduino toolchain](https://www.youtube.com/watch?v=aLG98s1qqsU&t=1680s). You have two versions to choose from.
- The [mainline Teensy controller code](https://github.com/DirectOutput/TeensyStripController) contained within the DirectOutput repo.
- (Recommended) [@Vroonsh's fork](https://github.com/Vroonsh/TeensyStripController) that improves the LED communication timing and allows for more LEDs per line (from 1100 to 2100 LEDs). This code is likely to be merged into the mainline repo at some point down the road.

The firmware for the [Wemos D1 controller](https://github.com/Vroonsh/PincabLedStrip) *should* also work on the Teensy but again, that has not been well tested as of yet ([Reference](https://discord.com/channels/652274650524418078/652363626547642420/1397235463546470471)).

If you happen to have a Teensy LC, [@jsm174 ](https://github.com/jsm174) has your back with [this firmware fork](https://github.com/jsm174/TeensyStripController).

TODO Finish

<a name="aledconfig"></a>
## Addressable LED Configuration

<a name="configfiles"></a>
### Configuration Files
The [website for the DOF Config Tool](https://configtool.vpuniverse.com/app/home) provides numerous references on how DOF works, as well as Downloads & Links to other key files and resources. They aren't listed there, but these Way of the Wrench videos do an *excellent* job of describing the setup of addressable LEDs and should be considered Must Watches
- [How to make a cabinet.xml file and install the teensy strip controller](https://www.youtube.com/watch?v=aLG98s1qqsU)
- [How to install Direct Output Framework](https://www.youtube.com/watch?v=zMZ1PhkxwbM).

Other videos in his [Virtual Pinball Cabinet playlist](https://www.youtube.com/watch?v=zMZ1PhkxwbM) covering the installation and testing of addressable LEDs are also well worth a watch.

The LED configuration and DOF support is spread across various `.xml` and `.ini` files. You'll need these four files at a bare minimum to get addressable LED strips working under DOF ([you'll need two more](#sdmatrixsetup) if you are using a LED Matrix as well):

- `tablemappings.xml` contains a mapping between the full text name of a table (e.g. "Tales of the Arabian Nights") to the abbreviated `RomName` of that table (e.g. "totan"). It is generated by the online [DOF Config Tool](https://configtool.vpuniverse.com/app/home) every time you select "Generate config". It seems that not all tables need this file for addressable LED effects to work properly, but some of them do so there is no point to skipping it. 
- `directoutputconfig30.ini` contains color definitions, macros, and LED effects *per table*. If LED effects are working on some tables but not others, it might be that the non-working tables are not listed in this configuration file. [Here is a sample file to get you started](files/directoutputconfig30.ini), though beware that it will become stale over time as it won't contain new tables or fixes. It is better to use the fresh file that is generated every time "Generate config" is selected from the online [DOF Config Tool](https://configtool.vpuniverse.com/app/home).
- `cabinet.xml` / `CabinetConfig.xml` / `whatever.xml`: the output file created by tools like [Cleveland Software Design's Cabinet File Generator](https://pinball-docs.clevelandsoftwaredesign.com/docs/AddressableLED/cabinetGenerator) or [Arnoz Tiny Tools](https://shop.arnoz.com/laboratoire/2022/10/14/arnoz-tiny-tools-dl/) ([Google Translated version](https://shop.arnoz.com/laboratoire/2022/10/14/arnoz-tiny-tools-dl/)). This file defines things like the connection settings to your microcontroller and the specific details of the LED strings and matrices you have connected to it. You can call this file whatever you like (we'll use `cabinet.xml` througout this page) but the name **must** match that defined in `GlobalConfig_B2SServer.xml` discussed next. No sample file provided here because there is such wide variation in hardware and setups.
- `GlobalConfig_B2SServer.xml` contains several settings for logging that you can set to either `true` or `false`. But perhaps more importantly, it also contains the name of the config file describing the detailed LED configuration mentioned above, so these two things need to match. A sample `GlobalConfig_B2SServer.xml` file is provided below. It tells DOF that you've named the file detailing your LED setup discussed previously in a config file named `cabinet.xml`. The logging settings within this file will make troubleshooting a lot easier should the need arise later.
```
<?xml version="1.0" encoding="utf-8"?>
<GlobalConfig xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:xsd="http://www.w3.org/2001/XMLSchema">
  <DOFPath />
  <CabinetConfigFilePattern>{GlobalConfigDirectory}/cabinet.xml</CabinetConfigFilePattern>
  <EnableLogging>true</EnableLogging>
  <ClearLogOnSessionStart>true</ClearLogOnSessionStart>
  <LogFilePattern>{GlobalConfigDirectory}/DirectOutput.log</LogFilePattern>
</GlobalConfig>
```

<a name="configlocation"></a>  
On Windows, place all config files in the directory `C:\DirectOutput\config`. On Linux / Mac, they go into a `directoutputconfig` subdirectory within the folder that contains the `VPinballX.ini` file (the location of which is documented [here](Glossary/#inilocation)). Create that subdirectory if need be, and remember that directory names on Linux / Mac are case sensitive. So for example...

```
/home/dk/.local/share/VPinballX/10.8/directoutputconfig/
```

> [!NOTE]
> The difference in locations between Windows and others systems is because the former uses an external plugin while the Linux / Mac versions use [the libdof library](https://github.com/jsm174/libdof) that is compiled in as part of VPinball itself.

The bulleted list above links to the tools provided by both the Arnoz Shop and Cleveland Software Design for generating the `cabinet.xml` file. The process is relatively straightforward for addressable LED strips, but one thing you need to know is how to specify the dimensions of the strip. This is especially the case for the Arnoz tool that does not depend on a predefined template but requires you to explicitly provide the width and height of the strip. Here it helps to keep in mind that an addressable LED strip is really a simplified LED matrix that, when mounted vertically on your pincab on either side of the playfield, is only a single column wide. This image by SwissLizard shows you all the names supported in the `cabinet.xml` file for the `<LedStripArrangement>` parameter.

<a name="ledstriparrangement"></a>
<p align="center">
<img src="img/dof/LedStripArrangement.jpg" width="600">
</p>

If the addressable LED strips are being mounted on either side of the playfield, you'll want to specify an arrangement that starts with either `TopDown` or `BottomUp`. It then becomes obvious that the `width` value you specify to the configuration tool is `1` and the `height` value is the number of LEDs on a given strip.

> [!IMPORTANT]
> Get the above backwards and it will mess up some effects but not all, making the error rather subtle and difficult to track down.

A snippet from a `cabinet.xml` file for an addressable LED Strip on the left side of the playfield connected to a Wemos microcontroller would then look something like this.

```
    ...
    <LedStrip>
      <Name>Left</Name>
      <Width>1</Width>
      <Height>141</Height>
      <LedStripArrangement>TopDownLeftRight</LedStripArrangement>
      <ColorOrder>RGB</ColorOrder>
      ...
```

Something else you'll probably want to do is set up combos within the [DOF Config Tool](https://configtool.vpuniverse.com/app/home) for the addressable LED strips on the left and right sides of your playfield. Setting up combos is discussed in detail [further down this page](#combosetup) but in short, you'll probably want to create a couple of combos like these:
- `PF Left Combo`: `PF Left Effects MX` + ` PF Left Flashers Mx`
- `PF Right Combo` `PF Right Effects MX` + ` PF Right Flashers Mx`

<a name="windowsspecific"></a>
### Windows Specific Configuration Details

Windows users generally have it pretty easy. Install DOF and put your config files in `c:\DirectOutput\Config`. But if you can't connect to your Wemos-based controller and see an error message something like this in your `directoutput.log` file...

```
EXCEPTION: Could not put the controller on com-port 'COM3' into the commandmode. Will not send data to the controller.
```
then you are likely running into [this issue](https://vpuniverse.com/forums/topic/7295-wemo-d1-mini-pro-not-working-with-pinballx-or-vpx/) discussed on the VPUniverse forums. There are a couple things you can try to fix this. First, [ensure your Wemos driver is updated](https://vpuniverse.com/forums/topic/7295-wemo-d1-mini-pro-not-working-with-pinballx-or-vpx/#findComment-84922) and that you disable Modem Handshake on the port used by the Wemos. (Image credit: [The Arnoz Shop](https://shop.arnoz.com/en/adressable-led/89-wemos-d1-mini-v300-welded-and-flashed.html))
<p align="center">
<img src="img/dof/WemosPortConfig.png">
</p>

If the problem persists, try [disabling any addressable LED strips](https://vpuniverse.com/forums/topic/7295-wemo-d1-mini-pro-not-working-with-pinballx-or-vpx/#findComment-79388) on your motherboard and disabling Windows Dynamic Lighting. Apparently, this service can hijack a com port on the Wemos when initialized.

<a name="linuxmacspecific"></a>
### Linux / Mac Specific Configuration Issues

#### Setting up ComPortName

DOF capability is built-in to the 10.8.1 Standalone version of VPinball that runs on Linux and Mac since late June, 2025. There are no additional plugins that are separately downloaded and installed. However, there is more setup that you're going to need to do.

First off, some of the online tools out there that generate the `cabinet.xml` file assume you are running Windows and that means they'll assume your microcontroller is hooked up to a COM port like `COM3`. There will be a line in the file that looks like this:

`<ComPortName>COM3</ComPortName>`

Linux and Mac will set up a port somewhere in the `/dev` directory. Find out which one by plugging in your controller and running `sudo dmesg`. In the example shown below for a Wemos D1 mini, `dmesg` reports that the device is attached to `ttyUSB0`.

```
$ sudo dmesg
<snip>
[ 6152.514481] usb 1-2.2: new full-speed USB device number 12 using xhci_hcd
[ 6152.756412] usb 1-2.2: New USB device found, idVendor=1a86, idProduct=7523, bcdDevice= 2.64
[ 6152.756420] usb 1-2.2: New USB device strings: Mfr=0, Product=2, SerialNumber=0
[ 6152.756421] usb 1-2.2: Product: USB Serial
[ 6152.787503] ch341 1-2.2:1.0: ch341-uart converter detected
[ 6152.788034] usb 1-2.2: ch341-uart converter now attached to ttyUSB0
```
The full path to the device is `/dev` + `ttyUSB0` to give `/dev/ttyUSB0`. The corresponding update to the `ComPortName` in the `cabinet.xml` file would look like this:

```
<ComPortName>/dev/ttyUSB0</ComPortName>
```

Note that this example is for Linux. A Mac user might see something a little more complicated, like `/dev/cu.usbserial-02G5PBVF`. The entry in the `cabinet.xml` file would then look like this:

```
<ComPortName>/dev/cu.usbserial-02G5PBVF</ComPortName>
```

There is an equivalent problem for Linux / Mac users to the one that Windows have that is documented above: the Wemos may fail to connect even if the `ComPortName` is set properly. The equivalent solution is to add the line `<ComPortDtrEnable>true</ComPortDtrEnable>` within the `<WemosD1MPStripController>` section of the `cabinet.xml` file. In other words...

```
    <WemosD1MPStripController>
      <snip>
      <ComPortDtrEnable>true</ComPortDtrEnable>
      <snip>
    </WemosD1MPStripController>
```

TODO Document setting up permissions so a regular user can access the microcontroller. It will look [something like this](https://discord.com/channels/652274650524418078/1076655472846831667/1384849767342936095)

#### Setting Up the VPinballX.ini File

VPX tables are coded a couple different ways. Some code their DOF effects directly so they will always activate regardless of other settings, like this example from Total Nuclear Annihilation.
```
    DOF 104, DOFPulse
```
Other tables contain code like this where what happens depends on the value of a variable like `DOFContactors` that happens to be defined within your `VPinballX.ini` file.

```
    PlaySoundAt SoundFX("CannoShot", DOFContactors),light41
```

It turns out that on the first launch of a table using `Controller.vbs`, [it will add these values](https://github.com/vpinball/vpinball/blob/753f688b1c68008c0c64c603f4b190860a0dcec9/scripts/controller.vbs#L9) to the `Controller` section of the `VPinballX.ini` file behind the scenes ~~*but only on Windows*.~~ **Note**: VPX 10.8.1 as of 2026-02-15 automates this across all versions [thanks to this commit](https://github.com/vpinball/vpinball/commit/40dd999f479bc42e708bfb39222b5646a1e6c248) that resolved [this issue](https://github.com/vpinball/vpinball/issues/3067#event-22805724882)

```
[Controller]
ForceDisableB2S= 0
DOFContactors    = 2
DOFKnocker        = 2
DOFChimes        = 2
DOFBell        = 2
DOFGear        = 2
DOFShaker        = 2
DOFFlippers    = 2
DOFTargets        = 2
DOFDropTargets    = 2
```

Note that the value can be `0`, `1`, or `2`. `0` enables only digital sound, `1` only DOF, and `2` both.

You'll need to make these same changes manually within your `VPinballX.ini` file or you'll end up missing out on various effects that are tied to sound and other events on some tables. For example, hitting the slingshots in Total Nuclear Annihilation will only activate Playfield addressable LED effects if `DOFContactors = 2`. Note that empty placeholder values will exist within the `[Controller]` section of the file; you'll only need to add the `2`'s.

> [!WARNING]
> At time of writing, there is a lot of churn in the VPinball codebase as it moves toward a plugin-based architecture that in turn affects these settings. Ask on Discord if you're having trouble.

In addition, we need to tell VPX to use the DOF and B2S Plugins and that varies by version.

- In version 10.8.0, these two items need to be enabled within the `[Standalone]` section of the `VPinballX.ini` file

```
B2SPlugins = 1
DOFPlugin = 1
```

- In version 10.8.1, the `B2SLegacy` and `DOF` plugins need to be enabled. They *should* be enabled by default on Linux / Mac but it doesn't hurt to be explicit about it. You can enable them by manually editing the `VPinballX.ini` file with the values shown below or by doing it from the Live UI brought up with the F12 key while in game.

```
[Plugin.B2SLegacy]
; Enable: Enable legacy B2S plugin [Default: 1]
Enable = 1
...
[Plugin.DOF]
Enable = 1
```

#### Testing on Linux / Mac

You've got your `.ini` and `.xml` files in place, your LEDs are all hooked up, but you want to try a simple test to make sure everything is connected and configured properly before trying to test on an actual table. If you've [compiled VPinball yourself](https://github.com/vpinball/vpinball/blob/master/make/README.md), you'll have access to a program called `dof_test`. From within the directory containing all of the VPinball files, do:

```
$ ./external/linux-x64/Release/libdof/libdof/build/dof_test  ij_l7
```

The program will print an extensive set of debugging messages that will let you know if it has been able to find and connect to your LED controller, etc. When it gets to the `S10` test, the LEDs will come on for a few seconds solid and then fade in & out for a few more seconds.  If you see this, congratulations! You are ready to try your setup out with a real VPX table. If you don't see this, scroll back through the debug output for clues on what might be wrong.

<a name="sdmatrixsetup"></a>
## LED Matrix Setup

<a name="matrixsupportfiles"></a>
### LED Matrix Support Files
Using a LED matrix on your cab, either standard density or HD? If so, there are a couple of other files generated by the [DOF Config Tool](https://configtool.vpuniverse.com/app/home) that you need to know about: `DirectOutputShapes.png` & `DirectOutputShapes.xml`. [TerryRed explains these two files in detail](https://www.youtube.com/watch?v=y3DdNzrrmQ8&t=455s) but basically:
- The `DirectOutputShapes.png` file is an array of small images that are basic building blocks for animations like sparkle effects and flashers, as well as three sets of letters and numbers in different sizes and weights.
- The `DirectOutputShapes.xml` file is the "roadmap" used by DOF to name & describe the individual elements in the image. That image looks like this.

<p align="center">
<img src="img/dof/DirectOutputShapes.png">
</p>

DOF depends on these files for animating LED Matrix displays so you'll want these files in place if you have one. These files go in DirectOutput's config directory, the location of which depends on your platform as detailed [here](#configlocation).

<a name="ledmatrixarrangement"></a>
### LED Matrix LED Arrangement

One thing of critical importance when setting up your LED strip or matrix is specifying the correct LED arrangement. How the individual LEDs in the matrix are connected with each other varies on whether your matrix is DIY or assembled from purchased modules, the vendor of those modules, how you've installed the matrix in your pincab, etc. Let's look again at the SwissLizard image showing all the names supported in the `cabinet.xml` file for the `<LedStripArrangement>` parameter.

<a name="ledstriparrangement"></a>
<p align="center">
<img src="img/dof/LedStripArrangement.jpg" width="600">
</p>

A snippet from a `cabinet.xml` file for a LED Matrix made of four 8 * 16 modules in a `TopDownAlternateLeftRight` arrangement connected to a Wemos microcontroller would then look something like this.

```
    ...
    <LedStrip>
      <Name>Matrix</Name>
      <Width>64</Width>
      <Height>8</Height>
      <LedStripArrangement>TopDownAlternateLeftRight</LedStripArrangement>
      <ColorOrder>RGB</ColorOrder>
      ...
```

<a name="sdmatrixsetupindof"></a>
### Setting up LED Matrices in the DOF Config Tool

<a name="combosetup"></a>
DOF supports the ideas of "combos", where the same toy (a LED matrix in our case) can be used for multiple things. If you have an LED Matrix (either standard or HD), the following combo is recommended:
- `PF Back Effects MX`
- `PF Back Flashers MX`
- `Custom MX 1`

In the DOF Config tool, that combo setup would look like the one outlined in red below.

<p align="center">
<img src="img/dof/PlayfieldMXCombos.jpg" width="600">
</p>

That combo can be named whatever you like, but that is the name that you will want to use when setting up DOF's Port Assignments for your Teensy or Wemos LED controller in the DOF Config Tool. Once you've got the combo defined, it can be used within the DOF Config Tool from the port assignments menu. This example shows three combos mapped to the first three outputs of a WS2811 device (in actual fact a Wemos D1 Mini).

<p align="center">
<img src="img/dof/ComboPortAssignments.jpg" width="600">
</p>

<a name="hdmatrixsetup"></a>
## HD LED Matrix Setup

<a name="hdvsstandard"></a>
### HD vs Standard Density Matrices

Conventional LED Matrices used in VPinball are built from individual WS2812B LEDs that are in the "5050" form factor (5.0mm x 5.0mm) arranged in grids of 8 * 8 or 8x16. HD LED Matrices also use WS2812B LEDs but in the "2020" (2.0mm x 2.0mm) form factor arranged in grids of 16x16 or 16x32. The current recommended HD matrix from the creators of the HD effects that run on them are these units available from AliExpress. 

<p align="center">
<img src="img/dof/HD-LED-Matrix.jpg">
</p>

These 16 * 32 displays are 80mm high x 160mm wide and are also available in 16 * 16 sizes that are 80mm x 80mm. The LEDs are mounted on a stiff PCB substrate that makes for easier mounting in a pincab vs. a flexible display. The separation between the LEDs makes for a taller display that looks a little more "matrix-y" than if the LEDs were packed tighter.

> [!TIP]
> The LEDs on these displays are interconnected in an alternating TopDown / BottomUp arrangement from left to right. They can actually be trimmed to width if you want to make use of every last bit of space across the width of your cabinet. All it takes is a little bravery and a sharp sidecutter or scoring tool to cut between two columns of LEDs. The usable piece will be on the left corresponding to the Data Input side of the matrix.

AliExpress vendors come and go, but the "WS2812 full color LED screen RGB color dot matrix 16 * 32 dot matrix SPI protocol 2020 small light beads" display from [YiFei LED Store](<https://www.aliexpress.com/item/4000939714620.html>) is a reputable vendor with good pricing that gets better as quantities go up. If you can't find an AliExpress vendor that will ship to your region or you'd prefer the LEDs more tightly packed, consider the displays from [L'atelier d'Arnoz](https://shop.arnoz.com/en/adressable-led/112-backboard-hd-16x16-hard-panel.html) or [Cleveland Software Design](https://www.clevelandsoftwaredesign.com/pinball-parts/p/addressable-led-panel). Wherever you get them from, these displays are surprisingly bright: most people run them at around 40% of full brightness.

You might be wondering if the standard density matrix effects will display properly on HD LED Matrices and the answer is definitely Yes. [As the DirectOutput documentation explains](https://directoutput.github.io/DirectOutput/inifiles.html#inifiles_bitmapeffectpara)...

> DOF can display a part of a bitmap image on a matrix toy. The defined part of the bitmap is scaled to the size of the matrix, so the actual resolution of the matrix does not matter.

In addition, other matrix effects [are positioned and sized as a percentage of the size of the matrix](https://directoutput.github.io/DirectOutput/inifiles.html#inifiles_matrixeffectpara) and not in terms of an absolute number of LED's. Thanks to this, standard density matrix effects look fine on an HD matrix. But HD matrix effects designed specifically for HD LED displays take full advantage of the additional resolution and look that much better.

To take advantage of these higher resolutions, it turns out that there is a lot more to do than just specifying a higher resolution in your `cabinet.xml` file, although you definitely need to do that too.

<a name="hdmatrixindof"></a>
### Setting up HD Matrices in the DOF Config Tool

First off, the DOF Config Tool has special fields for HD matrix effects named `PF Back Effects MX HD` and `PF Back Flashers MX HD`. If you think that you'd need to ensure these fields are filled in to take advantage of your HD matrix display, you'd be wrong. The problem is that a table needs to be specifically coded to take advantage of these fields, and very few are. Just because the HD fields are filled in in DOF doesn't mean its being used by the table unless the table script actually makes the call. It is best to forget about the MX HD fields in DOF: [there was a project in 2024 that copied a lot of code to the HD fields](https://vpuniverse.com/forums/topic/9319-populating-new-hd-sections-with-non-hd-mx-codes/) but that fizzled out and was never completed. Instead, HD matrix support works using custom DOF code to replace the regular `PF Back Effects MX` SD matrix code.

> It is strongly recommended that you *don't include* `PF Back Strobe MX` or `PF Back Beacon MX` when you are [setting up your combos](#combosetup) for HD matrices as they tend to interfere with other HD effects.

The HD effects created by the [Virtual Pinball Custom LED Effects (VPCLE)](https://www.facebook.com/groups/515014447452704/) group are now available from within the DOF Config Tool that you'll want to download by clicking the link shown below on the DOF home page to get `mx.rar`. This is a `.rar` archive of all the HD effects. You can also get it directly [at this link](https://configtool.vpuniverse.com/storage/mx.rar).

<p align="center">
<img src="img/dof/MXEffectsLink.jpg">
</p>

The DOF Config Tool now supports automatically updating all supported tables to HD effects at the click of the button in the image shown below. There is also a filter in the DOF Config tool that lets you show only those tables that have HD effects. This is a real time saver, but note that **you'll still need to download the `mx.rar` file linked above if you use this feature**. The archive includes all of the `.png` and `.gif` files that represent the HD effects that you'll need to save to your PC. The "Apply MX Configuration to All Tables" only copies over the text strings that detail how the HD effects are applied.

<p align="center">
<img src="img/dof/ApplyMXToAll.jpg">
</p>

By looking at the files in the `mx.rar` archive, you can get an idea of the approach taken by the VPCLE group in setting up these effects. Here is an example from Cactus Canyon

```
{	
    "table": "Cactus Canyon",	
    "type": "table_config",	
    "rom": "cc",	
    "rom_aliases": "",	
    "config": {	
        "74": {	
           "toy": "PF Left Flashers MX",	
           "user": "S28 Red AT10 AH10 L1 "	
        },	
        "80": {	
           "toy": "PF Left Effects MX",	
           "user": "W13 Golden_rod 2000 AFDEN30 AFMIN100 AFMAX150\/W18 Golden_rod AT80 AH20 APCRed\/W67 Golden_rod 250 AT0 AH50 ADU AS250\/W67 Golden_rod 250 AT50 AH50 ADD AS250\/W51 Golden_rod 250 AT60 AH40\/W16 Orange_red 250 AT80 AH20 ADD AS200\/W35 Red 250 W250 FD250 AT0 AH100 ADD AS400\/W86|W87 Golden_rod 250 AT60 AH20\/W46 Dark_orange 250 AT40 AH10\/W85 Turquoise 250 AT20 AH80 ADD AS250\/S6 Sienna 250 AT0 AH30 ADU AS250\/W82 Golden_rod Blink 490 BPW15 W250 AT0 AH100 ADD AS200"	
        },	
        "76": {	
           "toy": "PF Back Flashers MX",	
           "user": ""	
        },	
        "83": {	
           "toy": "PF Back Effects MX",	
           "user": "W13 White 500 F500 ABL0 ABW44 ABT0 ABH11 L20\/W13 White 1000 W500 F500 ABL0 ABW44 ABT11 ABH11 L19\/
           ...
           <snip>
        }	
   }	
}	

```
You'll notice that they update the standard density "MX" effects rather than populate the "HD" effects. You'll also see that they deliberately blank out the `PF Back Flashers MX` field: the back flashers tend to interfere with HD DOF effects created by this group.

TODO Write up that the images in `mx.rar` need to be extracted. They go into the directoutput config directory.

<a name="hdmatrixincabxml"></a>
### Setting Up HD Matrices in Your `cabinet.xml` File

You're using an HD Matrix built up from multiple HD panels and so you're going to want them to update as fast as possible. The problem is that the addressable LED's are commanded in a serial bitstream at a fixed data rate, so the more LEDs in your matrix, the longer it takes for the last LED in the line to be commanded and the slower the update rate.

The solution is to break up the serial addressing of the entire display into pieces by connecting the Data In connection of each panel to its own port on the LED controller. Each LED on each panel is still commanded in series, but each of the panels can be commanded in parallel. This makes the entire display built up from multiple panels update about as fast as a single panel can be updated. Nice.

Getting this to work is straightforward. The key is that **individual panels each connected to a different LED Controller output that have the same names will be combined into one**. The Cleveland Software Design's Cabinet File Generator and the Arnoz Tiny Tools Cacabinet Generator (not a typo BTW) take different approaches and create different XML files, but the result is the same in the end. Let's look at each in turn.

#### Cleveland Software Design's Cabinet File Generator

[Cleveland Software Design's Cabinet File Generator](https://pinball-docs.clevelandsoftwaredesign.com/docs/AddressableLED/cabinetGenerator) sets the same name for each output to the matrix automatically for you in their preconfigured setups.

<p align="center">
<img src="img/dof/ClevelandHDConfig.jpg">
</p>

A snippet of its output is below. Note that the size of the entire Back Panel matrix gets specified as the size of the individual 64 * 16 HD panel that they sell. Note also how the `OutputName`'s for each output to the matrix has the same name. That is the key that tells DOF to combine each of the individual 64 * 16 panels into one display. The `OutputNumber`'s corresponding to the DOF Port Assignments increment automatically by three in the predefined setup as well. This is different from the Arnoz approach as we'll see later but the end result is the same.

```
    <LedStrip>
      <Name>Back Panel</Name>
      <Width>64</Width>
      <Height>16</Height>
      ...
    </LedStrip>
    <LedWizEquivalent>
      <Name>LedWizEquivalent 30</Name>
      <LedWizNumber>30</LedWizNumber>
      <Outputs>
        ...
        <LedWizEquivalentOutput>
          <OutputName>Back Panel</OutputName>
          <LedWizEquivalentOutputNumber>7</LedWizEquivalentOutputNumber>
        </LedWizEquivalentOutput>
        <LedWizEquivalentOutput>
          <OutputName>Back Panel</OutputName>
          <LedWizEquivalentOutputNumber>10</LedWizEquivalentOutputNumber>
        </LedWizEquivalentOutput>
        <LedWizEquivalentOutput>
          <OutputName>Back Panel</OutputName>
          <LedWizEquivalentOutputNumber>13</LedWizEquivalentOutputNumber>
          ...
```

Each LED controller output in the `cabinet.xml` file will need its own set of three port assignments (one each for R, G, and B) in the DOF config tool. So a display made up of four HD panels will require 4 * 3 = 12 port assignments in the DOF Config Tool *with the same name given to each*. Here's an example of how you'd then set this up in the DOF Config tool.

**Example**: I am using the Cleveland Software Design Cabinet File Generator and have a pincab with a left playfield LED strip, a right playfield LED strip, and an HD matrix built up from four 16 * 64 panels. Each are built up from combo's already set up in DOF named `PF Left Combo`, `PF Right Combo`, and `PF Back Combo` respectively. The Port Assignments set up in DOF for my addressable LED controller would be as follows:
- `P:001: PF Left Combo`
- `P:004: PF Right Combo`
- `P:007: PF Back Combo`

TODO. Not sure if the three outputs that follow need to be setup up in the online config tool. Need to verify somehow.

- `P:010: PF Back Combo`
- `P:013: PF Back Combo`
- `P:016: PF Back Combo`

#### Arnoz Tiny Tools Cacabinet Generator

There is a great video on the L'atelier d'Arnoz YouTube channel [that shows exactly how to use the Arnoz Tiny Tools Cacabinet Generator](https://www.youtube.com/watch?v=TgOQpDubZ7A&t=120s) that is [available for download here](https://shop.arnoz.com/laboratoire/2022/10/14/arnoz-tiny-tools-dl/) ([Google Translated version](https://shop.arnoz.com/laboratoire/2022/10/14/arnoz-tiny-tools-dl/)) to work with an HD Display made from a number of panels. The trick here is to use the `Split` field and increment the number in that field by one for each output driving the matrix, with the first panel in the matrix having a `Split` value of `1`.

<p align="center">
<img src="img/dof/ArnozHDConfig.jpg">
</p>

Unlike the Cleveland Software Design online tool, there is no preconfigured template that sets a number of HD Matrix parameters for you. It is up to you to make sure that the name of each Addressable Toy is the same for each output to the matrix (`PF Matrix` in this example), that the `Split` number increments by one as you go, that the `DofOutputPort` *is the same number* for all of them, that the dimensions of each Addressable Toy in the matrix are the same dimensions, etc. Fortunately there is a good amount of error checking, and an error in the setup of a Toy will be shown in the GUI. Hovering your mouse over the error will show the rules you need to follow. Here, Output 5 and 6 were both assigned a `Split` of `3`. Changing the second one to `4` clears the error.

<p align="center">
<img src="img/dof/ArnozHDConfigBadSplit.jpg">
</p>

Here is a snippet of the XML created by the tool for a matrix with four 16 x 32 panels. Note how the XML shows the width and height as that of the entire HD Display of 16 x 128 vs that of a single panel shown in the Cleveland Software Design XML. And unlike the Cleveland Software Design tool, the XML generated by the Arnoz tool only specifies a single DOF output port (`7` in this example) in the XML, so a display made up of four HD panels will require just 1 * 3 = 3 port assignments in the DOF Config Tool. However, the end result is the same in both cases: merge the physical individual panels into one logical HD Matrix and and split the works across multiple outputs on the controller.

```
    <LedStrip>
      <Name>PF Matrix</Name>
      <Width>128</Width>
      <Height>16</Height>
      ...
    </LedStrip>
    <LedWizEquivalent>
      <Name>LedWizEquivalent 30</Name>
      <Outputs>
        ...
        <LedWizEquivalentOutput>
          <OutputName>PF Matrix</OutputName>
          <LedWizEquivalentOutputNumber>7</LedWizEquivalentOutputNumber>
        </LedWizEquivalentOutput>
      </Outputs>
      <LedWizNumber>30</LedWizNumber>
    </LedWizEquivalent>
  </Toys>
</Cabinet>
```

Here's an example of how you'd then set this up in the DOF Config tool.

**Example**: I am using the Arnoz Cacabinet File Generator and have a pincab with a left playfield LED strip, a right playfield LED strip, and an HD matrix built up from four 16 * 32 panels. Each are built up from combo's already set up in DOF named `PF Left Combo`, `PF Right Combo`, and `PF Back Combo` respectively. The Port Assignments set up in DOF for my addressable LED controller would be as follows:
- `P:001: PF Left Combo`
- `P:004: PF Right Combo`
- `P:007: PF Back Combo`

<a name="troubleshooting"></a>
## Troubleshooting

##### My LED controller is not recognized or repeatedly disconnects and reconnects
- Make sure the COM port (Windows) or device (Linux / Windows) is correctly specified
- Make sure your USB cable is a data cable that allows for communication between devices, not just a power cable meant only for charging devices. Even if you are sure it is a data cable, test it to verify that it can communicate properly with another device. These cables fail from time to time.
- Try a new USB cable. More than one person has been burned by a USB cable gone bad.
- If you are on Linux, make sure your user has sufficient permissions to access the device without requiring `sudo`. [This gist by @jsm174](https://gist.github.com/jsm174/d8711b7ea4af4501090f96f1db808202#sudo-workaround-ubuntu) shows the process for Ubuntu. Other distributions will be similar in that they'll require the addition of a `udev` rule to permit user access to the device without root. Otherwise you'll see errors like this one in your `directoutput.log` file.

```
2026.03.06 13:37:49.468	Initializing ComPort /dev/ttyUSB0 with these settings :
2026.03.06 13:37:49.468		BaudRate 2000000, Parity 0, DataBits 8, StopBits 1, R/W Timeouts 300ms
2026.03.06 13:37:49.468		Handshake Timings : Open 300ms, Loop Start/End 100/100ms, DTR enable true
2026.03.06 13:37:49.469	EXCEPTION: Could not connect to controller. Thread will quit: A exception occurred while trying to open the Com-port '/dev/ttyUSB0'. Will not send data to the controller.
```

- If you have a Wemos device
  - Windows: make sure that you have the "Disable Modem Handshake" checkbox on that COM port checked
  - Linux / Mac: make sure you have the line `<ComPortDtrEnable>true</ComPortDtrEnable>` in your `cabinet.xml` file
  - Linux: Check if you are on glibc version 2.42 with `ldd --version`. It has some changes under the hood that [break libserialport](https://sourceware.org/bugzilla/show_bug.cgi?id=33340#c15), the library used on Linux for communication to devices like the Wemos that have a USB to Serial converter chip onboard. If you are on version 2.42, there is a workaround you can try: assuming your Wemos is on `ttyUSB0`, type this on the command line and see if things start working again. Otherwise, update to glibc 2.43 or newer if possible which includes a fix.

```
stty -F /dev/ttyUSB0 2000000
```

##### The effects are not running the full length of my LED strip and my `cabinet.xml` file looks correct
- Are you using a Teensy? The Teensy firmware seems to have its own ideas for how the `<Width>` and `<Height>` values in the XML should be set. Try reversing the values and see if that solves the problem. The issue seems to be Teensy specific and doesn't seem to affect the Wemos: the latter seems happy to accommodate either value set to `1` as long as the other is set to the length of the strip. (Reference: [VPForums thread](https://www.vpforums.org/index.php?showtopic=55061))

##### The LED effects work fine on some tables but are missing on others
- Make sure you have `DOFContactors = 2` specified in your `VPinballX.ini` file. This should happen automatically on Windows but needs to be done manually on Linux / Mac.

##### I can't get any effects to look right with the Wemos

- If you flashed the firmware using Arnoz Tiny Tools, perhaps you've flashed the wrong firmware to it? Make sure you flashed `WemosD1MPLedstripController_ARNOZ_WS2812B_GRB.bin` as discussed [here](#wemos-d1-mini).

##### The effects on my LED strips work fine but I get no images / scrambled images on my matrix
- Make sure you have `DirectOutputShapes.png` and `DirectOutputShapes.xml` in the config directory
- Make sure you've specified the correct LED arrangement in your configuration tool [based on the SwissLizard diagram](#ledstriparrangement)

##### The colors on my HD LED matrixes look bad, especially blues and whites.
- The LEDs in these matrices seem to have poor color reproduction at low brightness values. Try to  increase the brightness in your `cabinet.xml` file to at least 30% e.g.

```
<Brightness>30</Brightness>
```

The image below [courtesy of Maniv on Discord](https://discord.com/channels/652274650524418078/652363626547642420/1426708762621644892) shows that image quality increases as the brightness value approaches 30%, above which the image just gets brighter and brighter.

<p align="center">
<img src="img/dof/MatrixBrightnessEffect.jpg" width="600">
</p>

<a name="tipsandtricks"></a>
## Tips and Tricks

### Speeding Up Startup

The usual default in the `cabinet.xml` file has the `AutoConfigEnabled` parameter set to `true`. That setting is necessary for PinOne devices but isn't for Teensy or Wemos devices. Try setting this parameter to `false` for faster startup time whenever a table is started.
