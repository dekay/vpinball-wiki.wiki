# The Visual Pinball .ini File #

**Warning**: This page is very much a work in progress! Much more is not documented than documented, but ya gotta start somewhere.

`VPinballX.ini` is the Visual Pinball X settings file introduced in Version 10.8. Previous to 10.8, the settings were stored in the Windows registry. If you are upgrading from a pre-10.8 version on Windows, this file will be automatically created and initialized from existing settings in the registry. On Windows, the file is in the standard Windows location for application data: `%AppData%/VPinballX/`. On Linux, it is located in `~/.vpinball`. The location can be changed in the INI/Editor/UI preferences to be located in the same folder as the executable if you wish.

The old method of storing the settings in the registry created a number of issues. The new approach

  - allows per table settings,
  - allows easier editing (manually or by a third party application),
  - allows the use different settings by specifying a custom ini file on the command line for the app or table settings (see CommandLineParameters.txt),
  - provides settings that are the same and can be shared between Windows version of VPX and the standalone version (Linux, Mac, Android, iOS, Raspberry Pi,...),
  - allows one to see all the available settings at once
  - allows easier collaboration by being able to share the setting file with bug reports.

<a name="pertableini"></a>If a file with the exact same name as the one of the table file but with an '.ini' extension is found along the table file, it will be used as a settings override for that table. This is extremely useful for adjusting things like Volume on a per-table basis. Note that when used in this way, only those lines that you want to override need to be contained within the table specific ini file. For example, this single line in a file `SpongeBob's Bikini Bottom Pinball VPW 2.1.ini` placed next to the 
`SpongeBob's Bikini Bottom Pinball VPW 2.1.vpx` table would set its Sound Effects volume to 75%.
```
    SoundVolume = 75
``` 
If you need to reset all settings to their default, just delete the file and it will be recreated the next time it runs. When a property is not defined (nothing after the `=` sign, VPX will use a default value for it. Related settings are grouped together in sections with names surrounded by square brackets e.g. `[Standalone]`.

### [Standalone] ###

The settings in this section are specific to the Standalone version of VPinball that runs on Linux, Mac, and mobile phones.

**LaunchTable**: 

**VPRegPath**: This can be used to override the VPinball table settings directory location. If set to `./`, the current table path will be used.

<a name="pinmamepath"></a>**PinMAMEPath**: Defines the path to the PinMAME folder. It is only used if no `pinmame` folder exists in the current table directory. The default is `~/.pinmame)`.

<a name="pinmamewindow"></a>**PinMAMEWindow**: 0 turns DMD window off, 1 turns DMD window on (Default is 1)

<a name="pinmamewindowx"></a>**PinMAMEWindowX**, **PinMAMEWindowY**, **PinMAMEWindowWidth**, **PinMAMEWindowHeight**: The x, y, width, height screen coordinates of the window used by PinMAME.

<a name="pinmamewindowrotation"></a>**PinMAMEWindowRotation**: 

<a name="altsound"></a>**AltSound**: 

<a name="altcolor"></a>**AltColor**: 

<a name="flexdmdwindow"></a>**FlexDMDWindow**:

<a name="flexdmdwindowx"></a>**FlexDMDWindowX**, **FlexDMDWindowY**, **FlexDMDWindowWidth**, **FlexDMDWindowHeight**: 

<a name="flexdmdwindowrotation"></a>**FlexDMDWindowRotation**: 

<a name="b2shidegrill"></a>**B2SHideGrill**: 0 to show grill (if it exists), 1 to hide grill

<a name="b2shideb2sdmd"></a>**B2SHideB2SDMD**: 0 to show extra DMD frame (if it exists), 1 to hide extra DMD frame

<a name="b2shideb2sbackglass"></a>**B2SHideB2SBackglass**: 0 to show backglass, 1 to hide backglass

<a name="b2shidedmd"></a>**B2SHideDMD**: 

<a name="b2sdualmode"></a>**B2SDualMode**: 

<a name="b2swindows"></a>**B2SWindows**: 0 to hide all the B2S windows (grill, DMD frame, backglass), 1 to show them according to the other settings

<a name="b2sbackglassx"></a>**B2SBackglassX**, **B2SBackglassY**, **B2SBackglassWidth**, **B2SBackglassHeight**: 

<a name="b2sbackglassrotation"></a>**B2SBackglassRotation**: 

<a name="b2sdmdx"></a>**B2SDMDX**,**B2SDMDY**, **B2SDMDWidth**, **B2SDMDHeight**: 

**B2SDMDRotation**: 

**B2SDMDFlipY**: 

**B2SPlugins**: 

<a name="pupcapture"></a>**PUPCapture**: 

<a name="pupplugin"></a>**PUPPlugin**: 

<a name="pupwindows"></a>**PUPWindows**: 

<a name="puptopperscreen"></a>**PUPTopperScreen**: 

<a name="puptopperwindow"></a>**PUPTopperWindow**: 

<a name="puptopperwindowx"></a>**PUPTopperWindowX**, **PUPTopperWindowY**, **PUPTopperWindowWidth**, **PUPTopperWindowHeight**: 

<a name="puptopperwindowrotation">**PUPTopperWindowRotation**: 

**PUPBackglassScreen**: 

<a name="pupbackglasswindow"></a>**PUPBackglassWindow**: 

<a name="pupbackglasswindowx"></a>**PUPBackglassWindowX**, **PUPBackglassWindowY**, **PUPBackglassWindowWidth**, **PUPBackglassWindowHeight**: 

**PUPBackglassWindowRotation**: 

**PUPDMDScreen**: 

**PUPDMDWindow**: 

<a name="pupdmdwindowx"></a>**PUPDMDWindowX**, **PUPDMDWindowY**, **PUPDMDWindowWidth**. **PUPDMDWindowHeight**: 

**PUPDMDWindowRotation**: 

**PUPPlayfieldScreen**: 

<a name="pupplayfieldwindow"></a>**PUPPlayfieldWindow**: 

<a name="pupplayfieldwindowx"></a>**PUPPlayfieldWindowX**, **PUPPlayfieldWindowY**, **PUPPlayfieldWindowWidth**, **PUPPlayfieldWindowHeight**: 

**PUPPlayfieldWindowRotation**: 

**PUPFullDMDScreen**: 

<a name="pupfulldmdwindow"></a>**PUPFullDMDWindow**: 

<a name="pupfulldmdwindow"></a>**PUPFullDMDWindowX**, **PUPFullDMDWindowY**, **PUPFullDMDWindowWidth**, **PUPFullDMDWindowHeight**: 

**PUPFullDMDWindowRotation**: 

**DOFPlugin**: 

**WindowRenderMode**: 

**ZeDMD**: 

**ZeDMDDevice**: 

**ZeDMDDebug**: 

**ZeDMDBrightness**: 

**ZeDMDWiFi**: 

**ZeDMDWiFiAddr**: 

**Pixelcade**: 

**PixelcadeDevice**: 

**DumpDMDTxt**: 

**DumpDMDRaw**: 

**FindDisplays**: 

**DMDServer**: 

**DMDServerAddr**: 

**DMDServerPort**: 

**WebServer**: 

**WebServerAddr**: 

**WebServerPort**: 

**WebServerDebug**: 

**RenderingModeOverride**: 

; Mobile specific settings

**TableListMode**: 

**TableListSort**: 

**Haptics**: 

**LiveUIOverride**: 

**TouchOverlay**: 

**TouchInstructions**: 

**ResetLogOnPlay**: 

## Plugin settings ##

Following the release of VPX 10.8, VPinball moved to a plugin-based system for components that were either separate from the main Windows version or had to be lumped in together with the Standalone version. The plugin system improves VPinball's cross-platform support and development. This section is likely to grow as more components are ported to the plugin system.

### [Plugin.PinMAME] ###

**Enable**: 

**PinMAMEPath**: 

### [Plugin.FlexDMD] ###

**Enable**: 

### [Plugin.Serum] ###

**Enable**: 

**CRZFolder**: 

### [Plugin.DMDUtil] ###

**Enable**: 

**LumTintR**: 

**LumTintG**: 

**LumTintB**: 

### [DMD] ###

**DMDFullScreen**: 

; Output mode

; 0 - Disabled

; 1 - Embedded in another output

; 2 - Native system window (maybe a window, exclusive fullscreen, VR headset,...)

**DMDOutput**: 

**DMDWndX**: 

**DMDWndY**: 

**DMDWidth**: 

**DMDHeight**: 

### [Player] ###

<a name="sound3d"></a>**Sound3D**: This is an integer value that selects how VPinball generates its audio. Six options are available.
  - 0 - Standard 2 channel (default)
  - 1 - Surround (All effects to rear channels)
  - 2 - Surround (Front is rear of cab)
  - 3 - Surround (Front is front of cab)
  - 4 - 7.1 Surround (Front is rear, back is side, backbox is front)
  - 5 - 7.1 Surround Sound Feedback (SSF) This exaggerates the positional feel of the playfield sound effects when played in a cabinet with exciter pairs positioned at each end of the cabinet

<a name="sounddevice"></a>**SoundDevice**: This is the text name of the main sound device that will be used by VPinball for Table mechanical sounds like flippers and bumpers (Music and backglass sounds are handled according to the `SoundDeviceBG` parameter discussed next). Determine this name by running VPinball with the `-listsnd` parameter. On Linux for example...
```
[dk@ryzen build]$ ./VPinballX_BGFX -listsnd
2025-02-11 08:45:29.270 INFO  [54718] [VPApp::InitInstance@891] Available sound devices:
2025-02-11 08:45:29.273 INFO  [54718] [VPApp::InitInstance@896] id 15: name=USB Audio S/PDIF Output, channels=2
2025-02-11 08:45:29.273 INFO  [54718] [VPApp::InitInstance@896] id 19: name=USB Audio Front Headphones, channels=2
2025-02-11 08:45:29.273 INFO  [54718] [VPApp::InitInstance@896] id 23: name=USB Audio Speakers, channels=2
2025-02-11 08:45:29.273 INFO  [54718] [VPApp::InitInstance@896] id 35: name=Baffin HDMI/DP Audio [Radeon RX 550 640SP / RX 560/560X] Digital Stereo (HDMI 3), channels=2
2025-02-11 08:45:29.273 INFO  [54718] [VPApp::InitInstance@896] id 39: name=CM106 Like Sound Device Analog Surround 7.1, channels=8
```
The popular StarTech 7.1 USB External Sound card is the last item in the list. To get VPinball to use it as its sound device...
```
    SoundDevice = CM106 Like Sound Device Analog Surround 7.1
```
Note the following:

- the name of the sound device is case sensitive. Paste it in exactly as shown by the `-listsnd` command
- the comma and any other text following the name of the device (e.g. `, channels=8`) should not be pasted into the ini file. Doing so will render VPinball unable to find your sound card
- the ability to switch VPinball between multiple sound devices that are exactly the same (e.g. two StarTech's) is not supported. This is a limitation in the SDL Mixer code used by VPinball.
- in the event that VPinball cannot find your sound device, you'll see a message like `No sound device by that name found in VPinball.ini.  Using Default` in your `vpinball.log` file.
- if the name is left blank, VPinball will use whatever the default audio device is on your system.

<a name="sounddevicebg"></a>**SoundDeviceBG**: This is the text name of the main sound device that will be used by VPinball for Music and Backglass sounds, including those from PUP packs and PinMAME (Table sounds are handled according to the `SoundDevice` parameter discussed previously). The ini file documents this setting with `"Optional secondary sound device for backglass. Use "VPinballX -listsnd" to get the id's."` However at time of writing, only one audio device is supported because of mixer limitations. If you set `SoundDevice` to a non-default value and leave this setting blank (to use the default), that effectively tells VPinball to use two different devices and that isn't supported. So either both `SoundDevice` and `SoundDeviceBG` should both be left blank to use your system's default, or they should both be set to exactly the same value. To go with the example for `SoundDevice` above:
```
    SoundDeviceBG = CM106 Like Sound Device Analog Surround 7.1
```
<a name="playmusic"></a>**PlayMusic**:  Setting this to 0 disables Music from being played, 1 enables Music (the default). Music sounds are those routed through `SoundDeviceBG` and includes not only music but backglass sounds plus PinMAME and PUP audio.

<a name="musicvolume"></a>**MusicVolume**: an integer number in the range of 0 - 100 for those sounds defined as Music above. The default value is 100 (maximum volume).

This is a good use case for [per-table ini settings](#pertableini). The Music volume across different tables is not standardized so some tables will be too quiet or too loud in comparison to the rest. Setting the global value to something less than 100 in `VPinballX.ini` gives some range to tweak the volume of individual tables higher or lower as you prefer.

<a name="playsound"></a>**PlaySound**: Setting this to 0 disables Table sounds from being played, 1 enables Table sounds (the default). Table sounds are those sounds routed through `SoundDevice` like those from flipper and bumpers.

<a name="soundvolume"></a>**SoundVolume**: an integer number in the range of 0 - 100 for the Table mechanical sounds as defined above. The default value is 100 (full volume)

; Nudge

**LRAxis**: 

**LRAxisFlip**: 

**UDAxis**: 

**UDAxisFlip**: 

<a name="pbwenabled"></a>**PBWEnabled**: This enables analog nudging from hardware acceleration sensors, both from purpose-built controllers like the KL25Z-based [Pinscape](https://github.com/mjrgh/Pinscape_Controller) or from video game console controllers like the Playstation 4 Dualshock. Setting this to 0 disables the acceleration sensor, 1 enables it (the default).

VPinball will also map a joystick to this function for some controllers like the XBox 360's that *does not* have a built-in accelerometer. **This can break the table physics** if your controller has some amount of vertical drift to it: the ball will either act floaty as if the table were near horizontal or slam downward as if the table was very steep. If you are experiencing strange table physics and are using a console controller, try setting `PBWEnabled = 0`. This will disable analog nudging on both X and Y. Alternatively, you can set one of the `PBWAccelGain` settings documented a little further down to `0` to disable analog nudge on just one axis to retain it on the other.

Historical note: PBW is apparently an abbreviation for the [Pinball Wizard controller](https://www.nanotechgaming.com/pinball-wizard.php) that dates back to at least 2009 and is still available for sale today. It was likely one of the first controllers with a built-in accelerometer to sense nudging

**PBWNormalMount**: 

**PBWDefaultLayout**: 

**PBWRotationCB**: 

**PBWRotationvalue**: 

**PBWAccelGainX**: 

**PBWAccelGainY**: 

**PBWAccelMaxX**: 

**PBWAccelMaxY**: 

**EnableNudgeFilter**: 

**EnableLegacyNudge**: 

**LegacyNudgeStrength**: 

**AccelVelocityInput**: 

; Tilt plumb

**TiltSensCB**: 

**TiltSensValue**: 

**TiltInertia**: 

; Plunger

**PlungerAxis**: 

**ReversePlungerAxis**: 

**DeadZone**: 

**PlungerRetract**: 

; Behavior while playing

**EnableMouseInPlayer**: 

**EnableCameraModeFlyAround**: 

; Main Input API

**InputApi**: 

; Keyboard input mappings

**DisableESC**: 

**LFlipKey**: 

**RFlipKey**: 

**StagedLFlipKey**: 

**StagedRFlipKey**: 

**LTiltKey**: 

**RTiltKey**: 

**CTiltKey**: 

**PlungerKey**: 

**FrameCount**: 

**DebugBalls**: 

**Debugger**: 

**AddCreditKey**: 

**AddCreditKey2**: 

**StartGameKey**: 

**MechTilt**: 

**RMagnaSave**: 

**LMagnaSave**: 

**ExitGameKey**: 

**VolumeUp**: 

**VolumeDown**: 

**LockbarKey**: 

**Enable3DKey**: 

**TableRecenterKey**: 

**TableUpKey**: 

**TableDownKey**: 

**EscapeKey**: 

**PauseKey**: 

**TweakKey**: 

**JoyCustom1Key**: 

**JoyCustom2Key**: 

**JoyCustom3Key**: 

**JoyCustom4Key**: 

; Joystick input mappings

**JoyLFlipKey**: 

**JoyRFlipKey**: 

**JoyStagedLFlipKey**: 

**JoyStagedRFlipKey**: 

**JoyPlungerKey**: 

**JoyAddCreditKey**: 

**JoyAddCredit2Key**: 

**JoyLMagnaSave**: 

**JoyRMagnaSave**: 

**JoyStartGameKey**: 

**JoyExitGameKey**: 

**JoyFrameCount**: 

**JoyVolumeUp**: 

**JoyVolumeDown**: 

**JoyLTiltKey**: 

**JoyCTiltKey**: 

**JoyRTiltKey**: 

**JoyMechTiltKey**: 

**JoyDebugKey**: 

**JoyDebuggerKey**: 

**JoyCustom1**: 

**JoyCustom2**: 

**JoyCustom3**: 

**JoyCustom4**: 

**JoyPMBuyIn**: 

**JoyPMCoin3**: 

**JoyPMCoin4**: 

**JoyPMCoinDoor**: 

**JoyPMCancel**: 

**JoyPMDown**: 

**JoyPMUp**: 

**JoyPMEnter**: 

**JoyLockbarKey**: 

**JoyTableRecenterKey**: 

**JoyTableUpKey**: 

**JoyTableDownKey**: 

**JoyPauseKey**: 

**JoyTweakKey**: 

; Rumble feedback

**RumbleMode**: 

; Video options

;   Playfield window

**PlayfieldDisplay**: 

**PlayfieldFullScreen**: 

**PlayfieldWndX**: 

**PlayfieldWndY**: 

**PlayfieldAspectRatio**: 

**PlayfieldWidth**: 

**PlayfieldHeight**: 

**PlayfieldRender10Bit**: 

**PlayfieldColorDepth**: 

**PlayfieldRefreshRate**: 

;   VR Preview window

**PreviewDisplay**: 

**PreviewFullScreen**: 

**PreviewWndX**: 

**PreviewWndY**: 

**PreviewAspectRatio**: 

**PreviewWidth**: 

**PreviewHeight**: 

**PreviewRender10Bit**: 

**PreviewColorDepth**: 

**PreviewRefreshRate**: 

**BGSet**: Defines the view mode used when running a table

  - 0 - Desktop (default)
  - 1 - Fullscreen: Gives you a top-down view on the playfield when playing on an actual virtual pinball cabinet. You can also use Fullscreen in a multi-window setup on your desktop.
  - 2 - Full Single Screen (FSS): Tries to show the whole machine including backglass if set up by the table designer. Otherwise it falls back to Desktop view.

<a name="syncmode"></a>**SyncMode**: Syncs the frame rate with the refresh rate of your monitor. This is specified as an integer in the range of 0 - 3.

  - 0 - None: No synchronization. VPX just runs as fast as possible. Unless you are playing on a very powerful system, this will lead to some input latency (due to lack of input syncing) and render latency (due to flooding the GPU frame queue)
  - 1 - Vertical Sync (VSync): Synchronize on video sync which avoids video tearing, but has higher input latency.
  - 2 - Adaptive VSync is the same as 'VSync', but when a frame is late (=missing the refresh rate), it is displayed immediately. This should reduce stutter but features the same input latency.
  - 3 - Frame Pacing (default): VPX will try to run the input & physics simulation continuously in real time instead of only once per frame. This lowers the input latency, especially if the computer is powerful enough to run at the monitor refresh rate. This also allows to have the input synchronized to PinMAME when enabling it, fixing some synchronization bugs seen in earlier version of VPinball.

<a name="maxframerate"></a>**MaxFramerate**: Sets the target rate that VPinball will generate video frames. This will influence input latency unless frame pacing is configured. The default is the playfield display refresh rate. Use `0` for an unbound frame rate (which also requires setting [SyncMode](#syncmode) to 0).

Whatever the value set here, the `SyncMode` setting still applies. Therefore, selecting a frame rate that is higher than the monitor refresh rate requires the use of 'None' for `SyncMode`. Note that VPinball will apply a minimum frame rate of 24fps to keep the game playable and prevent the physics from breaking.

<a name="maxprerenderedframes"></a>**MaxPrerenderedFrames**: Pre-rendering frames is a technique used to help reduce lag in games. Leave this value at the default of `0` if you have enabled "Low Latency" or "Anti Lag" settings in your graphics driver. Otherwise experiment with a value of `1` or `2` for a chance of lag reduction at the cost of a small framerate reduction.

<a name="fxaa"></a>**FXAA**: Specify the type and quality of the anti-aliasing (AA) algorithms used to smooth jagged visual edges. Pick from one of these seven values.

  - 0 - Disabled. This turns off anti-aliasing and is the default. This is the least demanding on your system but delivers the lowest image quality.
  - 1 - Fast FXAA ([Fast approximate anti-aliasing](https://en.wikipedia.org/wiki/Fast_approximate_anti-aliasing) works by selectively reducing the contrast of the image to smooth out visually obvious jaggies and isolated pixels. It's advantage is that it does not require large amounts of computing power.
  - 2 - Standard FXAA
  - 3 - Quality FXAA
  - 4 - Fast NFAA (Normal Filter Anti Aliasing). Both FXAA and NFAA are very efficient and considered to be the best trade-off of processing vs. artifacts. FXAA tends to be blurrier because of how it operates on contrast values, while NFAA more noticeably has grainy salt-and-pepper texture artifacts ([Source](https://www.reddit.com/r/ReShade/comments/sb4uac/can_anyone_help_me_figure_out_the_different_types/)).
  - 5 - Standard DLLA ([Deep Learning Anti Aliasing) offers a high degree of aliasing removal but can introduce large amounts of blur. It requires an Nvidia RTX card for the Tensor cores it depends on. ([Source](https://en.wikipedia.org/wiki/Deep_Learning_Anti-Aliasing))
  - 6 - Quality SMAA (Subpixel Morphological Antialiasing) has much more intelligent edge detection and is far better at reducing AA without blur, however it's about a magnitude of order more processing-intensive and doesn't work well with transparent textures. It's particularly effective at retaining sharp corners and fine text. While being less blurry than other algorithms it's known to struggle with images that have repetitive closely spaced patterns (e.g. leaves, chain linked fences) ([Source](https://www.reddit.com/r/ReShade/comments/sb4uac/can_anyone_help_me_figure_out_the_different_types/)).

Experiment to find a setting that works well for your setup. The higher the anti-alias setting, the higher the demand on your CPU and GPU. This is a good use case for [per-table ini settings](#pertableini): if your system struggles to run a demanding table smoothly, specify a lower value / lower quality setting for this parameter in a per-table ini file and use a higher value / higher quality setting in your global `VPinballX.ini` for the rest of your tables where your system is up to the task.

; Sharpen

; 0 - Disabled

; 1 - CAS

; 2 - Bilateral CAS

**Sharpen**: 

**ScaleFXDMD**: 

<a name="disableao"></a>**DisableAO**, **DynamicAO**:: AO stands for "Ambient Occlusions", which adds shadows around the edges of objects. These two settings are combined as a pair in the Windows configuration GUI and work as follows:

  - `DisableAO = 1`, `DynamicAO = 0`: This combination disables AO altogether. See below.
  - `DisableAO = 0`, `DynamicAO = 0`: This combination enables "Static AO", limiting its quality for better performance.
  - `DisableAO = 0`, `DynamicAO = 1`: This combination enables "Dynamic AO", a higher quality version of AO with contact shadows for dynamic objects that imposes higher performance requirements.
  - `DisableAO = 1`, `DynamicAO = 1`: Not supported.

Ambient occlusions are not rendered at a very high resolution in VPinball and many newer tables will bake in the shadows AO would generate anyway. Disabling AO with `DisableAO = 1`, `DynamicAO = 0` is a common optimization that improves performance with little impact on visual quality.

<a name="ssrefl"></a>**SSRefl**: 
; Screen Space Reflections
  - 0 - Disable screen space reflections (default)
  - 1 - Enable screen space reflections

<a name="pfreflection"></a>**PFReflection**: Adjusts the quality of playfield reflections vs performance. The "Dynamic" setting is recommended and will give the best visual results but may harm performance. "Static Only" has no performance cost except for VR rendering. Other options feature different trade-offs between quality and performance. This setting is an integer value with six possible values:

  - 0: Disable reflections (default?)
  - 1: Ball reflections only
  - 2: Static (prerendered) reflections only
  - 3: Static reflections and balls without depth sync. Static or dynamic reflections may be rendered when they should instead be occluded.
  - 4: Static and dynamic reflections without depth sync. Again, static or dynamic reflections may be rendered when they should instead be occluded.
  - 5: Dynamic. All reflections are dynamic, allowing for correct occlusion between them at the cost of performance (static reflections are still prerendered)

**MaxTexDimension**: 
; Max Texture Dimension
  - 0 - Unlimited (default)

<a name="aafactor"></a>**AAFactor**: 
; Anti-aliasing Supersampling
  - 0.00 to 2.00

<a name="msaasamples"></a>**MSAASamples**: Set the number of samples used for Multi-Sample Anti-Aliasing (MSAA). MSAA can help reduce geometry aliasing at the cost of performance and GPU memory. This can improve image quality if [supersampling](#aafactor) is not being used. The following four values are supported:

  - 0 - No MSAA
  - 4 - 4 samples
  - 6 - 6 samples
  - 8 - 8 samples

**DisableDWM**: 

**UseNVidiaAPI**: 

**HDRDisableToneMapper**: 

**HDRGlobalExposure**: 

**ForceBloomOff**: 
; Bloom Effects
; 0 - Enabled
; 1 - Disabled

**ForceMotionBlurOff**: 
; Ball Motion Blur
; 0 - Enabled
; 1 - Disabled

**ForceAnisotropicFiltering**: 
; Anisotropic Texture Filtering
; 0 - Disabled
; 1 - Enabled

**CompressTextures**: 

**SoftwareVertexProcessing**: 

**GfxBackend**: This setting is *only* applicable for the [BGFX rendering backend](https://github.com/bkaradzic/bgfx) introduced in VPinball 10.8.1. BGFX provides a cross-platform abstraction to modern rendering API's without having to code directly to those API's. The differences between some of the different backends are documented in [the VPinball docs](https://github.com/vpinball/vpinball/blob/master/docs/Build%20Differences.md#bgfx).

  - Valid values for `GfxBackend` are: `Noop`, `Agc`, `Direct3D11`, `Direct3D12`, `Gnm`, `Metal`, `Nvn`, `OpenGLES`, `OpenGL`, `Vulkan`, `Default`
    - Don't worry if you don't know what some of these values are. Some like `Gnm` and `Nvn` are console specific and supported by BGFX backend but not by VPinball itself.
  - The `Default` value by platform is as follows:
    - `OpenGLES` on Android
    - `Metal` on Apple devices
    - `Vulkan` for all other platforms

; Stereo rendering (VR have its own dedicated section)

**Stereo3D**: 

**Stereo3DEnabled**: 

**Stereo3DFake**: 

; Anaglyph settings

**Stereo3DBrightness**: 

**Stereo3DSaturation**: 

**Stereo3DDefocus**: 

; True stereo settings

**Stereo3DEyeSeparation**: 

; Parallax stereo settings

**Stereo3DYAxis**: 

**Stereo3DOffset**: 

**Stereo3DMaxSeparation**: 

**Stereo3DZPD**: 

; Ball options

**DisableLightingForBalls**: 

**BallAntiStretch**: 

**OverwriteBallImage**: 

**BallImage**: 

**DecalImage**: 

**BallTrail**: 

**BallTrailStrength**: 

; Replace table's scene lighting emission scale setup, eventually based on automatic Day/Night computed from geographic position

**OverrideTableEmissionScale**: 

**EmissionScale**: 

**DynamicDayNight**: 

**Latitude**: 

**Longitude**: 

; Visual nudge strength

**NudgeStrength**: 

; Level of detail for ball and ramps

**AlphaRampAccuracy**: 

; External application capture options

**CaptureExternalDMD**: 

**DMDSource**: 

**CapturePUP**: 

**BGSource**: 

; Counters decremented after each run

**NumberOfTimesToShowTouchMessage**: 

; Show the touch overlay

**TouchOverlay**: 

; Use cache to limit stutters and speedup loading

**CacheMode**: 

; Display physical setup

**ScreenWidth**: 

**ScreenHeight**: 

**ScreenInclination**: 

**ScreenPlayerX**: 

**ScreenPlayerY**: 

**ScreenPlayerZ**: 

**BAMHeadTracking**: 

; # Camera default layout

### [Defaults\Camera] ###

; Desktop default (desktop in landscape)

**DesktopMode**: 

**DesktopFov**: 

**DesktopLookAt**: 

**DesktopViewVOfs**: 

**DesktopCamX**: 

**DesktopCamY**: 

**DesktopCamZ**: 

**DesktopScaleX**: 

**DesktopScaleY**: 

**DesktopScaleZ**: 

; Full Single Screen defaults (desktop in portrait with backglass at top)

**FSSMode**: 

**FSSFov**: 

**FSSLookAt**: 

**FSSViewVOfs**: 

**FSSCamX**: 

**FSSCamY**: 

**FSSCamZ**: 

**FSSScaleX**: 

**FSSScaleY**: 

**FSSScaleZ**: 

; Override of table properties

### [TableOverride] ###

**Difficulty =

**ToneMapper =

**Exposure =

; Desktop POV

**ViewDTMode =

**ViewDTScaleX =

**ViewDTScaleY =

**ViewDTScaleZ =

**ViewDTPlayerX =

**ViewDTPlayerY =

**ViewDTPlayerZ =

**ViewDTLookAt =

**ViewDTRotation =

**ViewDTFOV =

**ViewDTLayback =

**ViewDTHOfs =

**ViewDTVOfs =

**ViewDTWindowTop =

**ViewDTWindowBot =

; Cabinet POV

**ViewCabMode =

**ViewCabScaleX =

**ViewCabScaleY =

**ViewCabScaleZ =

**ViewCabPlayerX =

**ViewCabPlayerY =

**ViewCabPlayerZ =

**ViewCabLookAt =

**ViewCabRotation =

**ViewCabFOV =

**ViewCabLayback =

**ViewCabHOfs =

**ViewCabVOfs =

**ViewCabWindowTop =

**ViewCabWindowBot =

; Full Single Screen POV

**ViewFSSMode =

**ViewFSSScaleX =

**ViewFSSScaleY =

**ViewFSSScaleZ =

**ViewFSSPlayerX =

**ViewFSSPlayerY =

**ViewFSSPlayerZ =

**ViewFSSLookAt =

**ViewFSSRotation =

**ViewFSSFOV =

**ViewFSSLayback =

**ViewFSSHOfs =

**ViewFSSVOfs =

**ViewFSSWindowTop =

**ViewFSSWindowBot =

; # VR Player preferences

### [PlayerVR] ###

; VR device setting

**AskToTurnOn**: 

; OpenXR settings

**ResFactor**: 

; OpenVR settings

**ScaleToFixedWidth**: 

**ScaleAbsolute**: 

**ScaleRelative**: 

**NearPlane**: 

**EyeFBFormat**: 

; Table position

**Slope**: 

**Orientation**: 

**TableX**: 

**TableY**: 

**TableZ**: 

; Preview

**VRPreviewDisabled**: 

**VRPreview**: 

**ShrinkPreview**: 

**WindowPosX**: 

**WindowPosY**: 

**PreviewWidth**: 

**PreviewHeight**: 

; Controller preferences

### [Controller] ###

**ForceDisableB2S**: 

**DOFContactors**: 

**DOFKnocker**: 

**DOFChimes**: 

**DOFBell**: 

**DOFGear**: 

**DOFShaker**: 

**DOFFlippers**: 

**DOFTargets**: 

**DOFDroptargets**: 

### [Editor] ###

; Behavior

**SelectTableOnStart**: 

**SelectTableOnPlayerClose**: 

; Viewport settings

**ShowDragPoints**: 

**DrawLightCenters**: 

**GridSize**: 

**RenderSolid**: 

**BackgroundColor**: 

**FillColor**: 

**ElementSelectColor**: 

**ElementSelectLockedColor**: 

**DefaultMaterialColor**: 

**GroupElementsInCollection**: 

**Units**: 

; Auto save

**AutoSaveOn**: 

**AutoSaveTime**: 

; Debug tools

**ThrowBallsAlwaysOn**: 

**ThrowBallSize**: 

**ThrowBallMass**: 

**BallControlAlwaysOn**: 

**EnableLog**: 

**LogScriptOutput**: 

; Main window

**WindowMaximized**: 

**WindowLeft**: 

**WindowTop**: 

**WindowRight**: 

**WindowBottom**: 

; Properties window

**PropertiesVisible**: 

**PropertiesFloating**: 

; Script window

**AlwaysViewScript**: 

**CodeViewPosX**: 

**CodeViewPosY**: 

**CodeViewPosWidth**: 

**CodeViewPosHeight**: 

**; Search/Select window

**SearchSelectPosX**: 

**SearchSelectPosY**: 

**SearchSelectWidth**: 

**SearchSelectHeight**: 

; Image manager

**ImageMngPosX**: 

**ImageMngPosY**: 

**ImageMngWidth**: 

**ImageMngHeight**: 

; Debugger

**DebuggerPosX**: 

**DebuggerPosY**: 

**DebuggerWidth**: 

**DebuggerHeight**: 

; Collection manager

**CollectionMngPosX**: 

**CollectionMngPosY**: 

; Material manager

**MaterialMngPosX**: 

**MaterialMngPosY**: 

**MaterialMngWidth**: 

**MaterialMngHeight**: 

; Sound manager

**SoundMngPosX**: 

**SoundMngPosY**: 

; Renderprobe manager

**RenderProbeMngPosX**: 

**RenderProbeMngPosY**: 

**RenderProbeMngWidth**: 

**RenderProbeMngHeight**: 

; Script Editor preferences

### [CVEdit] ###

**BackGroundColor**: 

**BackGroundSelectionColor**: 

**DisplayAutoComplete**: 

**DisplayAutoCompleteAfter**: 

**DwellDisplay**: 

**DwellHelp**: 

**DwellDisplayTime**: 

**Default**: 

**Default_color**: 

**Default_FontPointSize**: 

**Default_Font**: 

**Default_FontWeight**: 

**Default_FontItalic**: 

**Default_FontUnderline**: 

**Default_FontStrike**: 

**ShowVBS**: 

**ShowVBS_color**: 

**ShowVBS_FontPointSize**: 

**ShowVBS_Font**: 

**ShowVBS_FontWeight**: 

**ShowVBS_FontItalic**: 

**ShowVBS_FontUnderline**: 

**ShowVBS_FontStrike**: 

**ShowComponents**: 

**ShowComponents_color**: 

**ShowComponents_FontPointSize**: 

**ShowComponents_Font**: 

**ShowComponents_FontWeight**: 

**ShowComponents_FontItalic**: 

**ShowComponents_FontUnderline**: 

**ShowComponents_FontStrike**: 

**ShowSubs**: 

**ShowSubs_color**: 

**ShowSubs_FontPointSize**: 

**ShowSubs_Font**: 

**ShowSubs_FontWeight**: 

**ShowSubs_FontItalic**: 

**ShowSubs_FontUnderline**: 

**ShowSubs_FontStrike**: 

**ShowRemarks**: 

**ShowRemarks_color**: 

**ShowRemarks_FontPointSize**: 

**ShowRemarks_Font**: 

**ShowRemarks_FontWeight**: 

**ShowRemarks_FontItalic**: 

**ShowRemarks_FontUnderline**: 

**ShowRemarks_FontStrike**: 

**ShowLiterals**: 

**ShowLiterals_color**: 

**ShowLiterals_FontPointSize**: 

**ShowLiterals_Font**: 

**ShowLiterals_FontWeight**: 

**ShowLiterals_FontItalic**: 

**ShowLiterals_FontUnderline**: 

**ShowLiterals_FontStrike**: 

**ShowVPcore**: 

**ShowVPcore_color**: 

**ShowVPcore_FontPointSize**: 

**ShowVPcore_Font**: 

**ShowVPcore_FontWeight**: 

**ShowVPcore_FontItalic**: 

**ShowVPcore_FontUnderline**: 

**ShowVPcore_FontStrike**: 

**EverythingElse**: 

**EverythingElse_color**: 

**EverythingElse_FontPointSize**: 

**EverythingElse_Font**: 

**EverythingElse_FontWeight**: 

**EverythingElse_FontItalic**: 

**EverythingElse_FontUnderline**: 

**EverythingElse_FontStrike**: 

; # Recent directory

### [RecentDir] ###

**LoadDir**: 

**ImageDir**: 

**ImportDir**: 

**SoundDir**: 

**MaterialDir**: 

**POVDir**: 

**PhysicsDir**: 

**TableFileName0**: 

**TableFileName1**: 

**TableFileName2**: 

**TableFileName3**: 

**TableFileName4**: 

**TableFileName5**: 

**TableFileName6**: 

**TableFileName7**: 

**; # User custom defaults for parts

### [DefaultProps\Bumper] ###

**Force**: 

**Scatter**: 

**HeightScale**: 

**RingSpeed**: 

**Orientation**: 

**Threshold**: 

**Surface**: 

**TimerEnabled**: 

**TimerInterval**: 

**CapVisible**: 

**BaseVisible**: 

**RingVisible**: 

**SkirtVisible**: 

**ReflectionEnabled**: 

**HasHitEvent**: 

**Collidable**: 

### [DefaultProps\Decal] ###

**Width**: 

**Height**: 

**Rotation**: 

**Image**: 

**Surface**: 

**DecalType**: 

**Text**: 

**Sizing**: 

**Color**: 

**VerticalText**: 

**FontSize**: 

**FontName**: 

**FontWeight**: 

**FontCharSet**: 

**FontItalic**: 

**FontUnderline**: 

**FontStrikeThrough**: 

### [DefaultProps\EMReel] ###

**Image**: 

**Sound**: 

**UseImageGrid**: 

**Visible**: 

**ImagesPerRow**: 

**Transparent**: 

**ReelCount**: 

**Width**: 

**Height**: 

**ReelSpacing**: 

**MotorSteps**: 

**DigitRange**: 

**UpdateInterval**: 

**BackColor**: 

**TimerEnabled**: 

**TimerInterval**: 

### [DefaultProps\Flasher] ###

**Height**: 

**RotX**: 

**RotY**: 

**RotZ**: 

**Color**: 

**TimerEnabled**: 

**TimerInterval**: 

**ImageA**: 

**ImageB**: 

**Opacity**: 

**ModulateVsAdd**: 

**FilterAmount**: 

**Visible**: 

**AddBlend**: 

**DMD**: 

**DisplayTexture**: 

**ImageMode**: 

**Filter**: 


### [DefaultProps\Flipper] ###

; Physics

**Scatter**: 

**Strength**: 

**EOSTorque**: 

**EOSTorqueAngle**: 

**ReturnStrength**: 

**Mass**: 

**Speed**: 

**Elasticity**: 

**ElasticityFalloff**: 

**Friction**: 

**RampUp**: 

; Geometry and visuals

**StartAngle**: 

**EndAngle**: 

**BaseRadius**: 

**EndRadius**: 

**Length**: 

**MaxDifLength**: 

**TimerEnabled**: 

**TimerInterval**: 

**Color**: 

**RubberColor**: 

**Surface**: 

**Height**: 

**RubberThickness**: 

**RubberHeight**: 

**RubberWidth**: 

**Visible**: 

**Enabled**: 

**ReflectionEnabled**: 

### [DefaultProps\Gate] ###

**Elasticity**: 

**Friction**: 

**AntiFriction**: 

**Scatter**: 

**GravityFactor**: 

**Length**: 

**Height**: 

**Rotation**: 

**ShowBracket**: 

**Collidable**: 

**AngleMin**: 

**AngleMax**: 

**Visible**: 

**TimerEnabled**: 

**TimerInterval**: 

**Surface**: 

**TwoWay**: 

**ReflectionEnabled**: 

**GateType**: 

### [DefaultProps\HitTarget] ###

; Phsyics

**Elasticity**: 

**ElasticityFalloff**: 

**Friction**: 

**Scatter**: 

; Visuals

**LegacyMode**: 

**TimerEnabled**: 

**TimerInterval**: 

**Visible**: 

**IsDropped**: 

**Position_Z**: 

**DropSpeed**: 

**ScaleX**: 

**ScaleY**: 

**ScaleZ**: 

**Orientation**: 

**Image**: 

**HitEvent**: 

**HitThreshold**: 

**Elasticity**: 

**ElasticityFalloff**: 

**Friction**: 

**Scatter**: 

**TargetType**: 

**Collidable**: 

**DisableLighting**: 

**DisableLightingBelow**: 

**ReflectionEnabled**: 

**RaiseDelay**: 

### [DefaultProps\Kicker] ###

**TimerEnabled**: 

**TimerInterval**: 

**Enabled**: 

**HitAccuracy**: 

**HitHeight**: 

**Orientation**: 

**Radius**: 

**Scatter**: 

**KickerType**: 

**Surface**: 

**FallThrough**: 

**Legacy**: 

### [DefaultProps\Light] ###

**Falloff**: 

**FalloffPower**: 

**LightState**: 

**TimerEnabled**: 

**TimerInterval**: 

**Color**: 

**ColorFull**: 

**OffImage**: 

**BlinkPattern**: 

**BlinkInterval**: 

**Intensity**: 

**TransmissionScale**: 

**Surface**: 

**FadeSpeedUp**: 

**FadeSpeedDown**: 

**Bulb**: 

**ImageMode**: 

**ShowBulbMesh**: 

**StaticBulbMesh**: 

**ShowReflectionOnBall**: 

**ScaleBulbMesh**: 

**BulbModulateVsAdd**: 

**BulbHaloHeight**: 

### [DefaultProps\LightSequence] ###

**UpdateInterval**: 

**Collection**: 

**CenterX**: 

**CenterY**: 

**TimerEnabled**: 

**TimerInterval**: 

### [DefaultProps\Plunger] ###

**Height**: 

**Width**: 

**ZAdjust**: 

**Stroke**: 

**PullSpeed**: 

**ReleaseSpeed**: 

**PlungerType**: 

**AnimFrames**: 

**Color**: 

**Image**: 

**TimerEnabled**: 

**TimerInterval**: 

**Surface**: 

**MechPlunger**: 

**AutoPlunger**: 

**MechStrength**: 

**ParkPosition**: 

**Visible**: 

**ScatterVelocity**: 

**MomentumXfer**: 

**CustomTipShape**: 

**CustomRodDiam**: 

**CustomRingGap**: 

**CustomRingDiam**: 

**CustomRingWidth**: 

**CustomSpringDiam**: 

**CustomSpringGauge**: 

**CustomSpringLoops**: 

**CustomSpringEndLoops**: 

**ReflectionEnabled**: 

### [DefaultProps\Primitive] ###

**Elasticity**: 

**ElasticityFalloff**: 

**Friction**: 

**Scatter**: 

**SideColor**: 

**Visible**: 

**StaticRendering**: 

**DrawTexturesInside**: 

**Position_Z**: 

**Size_X**: 

**Size_Y**: 

**Size_Z**: 

**RotAndTra0**: 

**RotAndTra1**: 

**RotAndTra2**: 

**RotAndTra3**: 

**RotAndTra4**: 

**RotAndTra5**: 

**RotAndTra6**: 

**RotAndTra7**: 

**RotAndTra8**: 

**Image**: 

**NormalMap**: 

**HitEvent**: 

**HitThreshold**: 

**Elasticity**: 

**ElasticityFalloff**: 

**Friction**: 

**Scatter**: 

**AddBlend**: 

**Opacity**: 

**Color**: 

**EdgeFactorUI**: 

**CollisionReductionFactor**: 

**Collidable**: 

**IsToy**: 

**DisableLighting**: 

**DisableLightingBelow**: 

**ReflectionEnabled**: 

**BackfacesEnabled**: 

**DisplayTexture**: 

**ObjectSpaceNormalMap**: 

### [DefaultProps\Ramp] ###

**HeightBottom**: 

**HeightTop**: 

**WidthBottom**: 

**WidthTop**: 

**RampType**: 

**TimerEnabled**: 

**TimerInterval**: 

**Image**: 

**ImageMode**: 

**ImageWalls**: 

**LeftWallHeight**: 

**RightWallHeight**: 

**LeftWallHeightVisible**: 

**RightWallHeightVisible**: 

**HitEvent**: 

**HitThreshold**: 

**Elasticity**: 

**Friction**: 

**Scatter**: 

**Collidable**: 

**Visible**: 

**ReflectionEnabled**: 

**WireDiameter**: 

**WireDistanceX**: 

**WireDistanceY**: 

### [DefaultProps\Rubber] ###

**Height**: 

**HitHeight**: 

**Thickness**: 

**HitEvent**: 

**TimerEnabled**: 

**TimerInterval**: 

**Image**: 

**Elasticity**: 

**ElasticityFalloff**: 

**Friction**: 

**Scatter**: 

**Collidable**: 

**Visible**: 

**EnableStaticRendering**: 

**EnableShowInEditor**: 

**RotX**: 

**RotY**: 

**RotZ**: 

**ReflectionEnabled**: 

### [DefaultProps\Spinner] ###

**Length**: 

**Rotation**: 

**ShowBracket**: 

**Height**: 

**AngleMax**: 

**AngleMin**: 

**Elasticity**: 

**AntiFriction**: 

**Scatter**: 

**Visible**: 

**TimerEnabled**: 

**TimerInterval**: 

**Image**: 

**Surface**: 

**ReflectionEnabled**: 

### [DefaultProps\Wall] ###

**Elasticity**: 

**ElasticityFallOff**: 

**Friction**: 

**Scatter**: 

**Width**: 

**Length**: 

**TimerEnabled**: 

**TimerInterval**: 

**HitEvent**: 

**HitThreshold**: 

**SlingshotThreshold**: 

**TopImage**: 

**SideImage**: 

**Droppable**: 

**Flipbook**: 

**IsBottomSolid**: 

**HeightBottom**: 

**HeightTop**: 

**DisplayTexture**: 

**SlingshotForce**: 

**SlingshotAnimation**: 

**Elasticity**: 

**ElasticityFallOff**: 

**Friction**: 

**Scatter**: 

**Visible**: 

**SideVisible**: 

**Collidable**: 

**DisableLighting**: 

**DisableLightingBelow**: 

**ReflectionEnabled**: 

### [DefaultProps\TextBox] ###

**Width**: 

**Height**: 

**BackColor**: 

**FontColor**: 

**TimerEnabled**: 

**TimerInterval**: 

**Transparent**: 

**DMD**: 

### [DefaultProps\Timer] ###

**TimerEnabled**: 

**TimerInterval**: 

### [DefaultProps\Trigger] ###

**TimerEnabled**: 

**TimerInterval**: 

**Enabled**: 

**Visible**: 

**HitHeight**: 

**Radius**: 

**Rotation**: 

**WireThickness**: 

**ScaleX**: 

**ScaleY**: 

**Shape**: 

**Surface**: 

**AnimSpeed**: 

**ReflectionEnabled**: 

; # Version of tables and application used

### [Version] ###

**VPinball**: 
