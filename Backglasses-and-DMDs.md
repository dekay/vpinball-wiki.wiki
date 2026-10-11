<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

> [!NOTE]
> This page is just getting off the ground. Much more detail to come.

## Backglasses

## DMDs

## Display Types

Early pinball machines displayed scoring and other information to the user on alphanumeric segmented displays built from either vacuum flourescent or LEDs. Later machines adopted Dot Matrix Displays (DMDs) built from grids of individual LEDs, often in an aspect ratio of 4:1. DMDs added a lot of flexibility, allowing the display of dynamic graphical effects during gameplay on top of basic information like scoring. These pictures courtesy of [@jsm174](https://github.com/jsm174) show the two different display types.

![Alphanumeric Display](img/displays/AlphaDisplay.jpg)

![Dot Matrix Display DMD](img/displays/DMDDisplay.jpg)

### Display Profiles

VPinball supports eight different display profiles for alphanumeric displays and seven different display profiles for DMDs. Selecting `F12` to bring up the LiveUI and selecting `Alpha/DMD Profile Settings` allows you to select a profile for editing.

![Alphanumeric Display Settings](img/displays/AlphaDisplaySettings.jpg)

The alphanumeric and dot matrix displays have a different settings

**Alphanumeric Settings**
![Alphanumeric Display Settings](img/displays/AlphaDisplaySettings.jpg)

**DMD Settings**
![Dot Matrix Display DMD](img/displays/DMDDisplaySettings.jpg)

VPinball maps these separately internally. This information comes in useful if you are editing the display parameters in the `VPinballX.ini` file. 

| Name in .ini | Index | Name in LiveUI |
| :--- | :---: | :--- |
| Profile1  | 0  | Alpha: Neon Plasma |
| Profile2  | 1  | Alpha: Blue VFD |
| Profile3  | 2  | Alpha: Green VFD |
| Profile4  | 3  | Alpha: Red LED |
| Profile5  | 4  | Alpha: Green LED |
| Profile6  | 5  | Alpha: Yellow LED |
| Profile7  | 6  | Alpha: Generic Plasma |
| Profile8  | 7  | Alpha: Generic LED |

| Name in .ini | Index | Name in LiveUI |
| :--- | :---: | :--- |
| Profile1  | 0  | DMD: Legacy VPX  | 
| Profile2  | 1  | DMD: Neon Plasma  |
| Profile3  | 2  | DMD: Red LED |
| Profile4  | 3  | DMD: Green LED |
| Profile5  | 4  | DMD: Yellow LED |
| Profile6  | 5  | DMD: Generic Plasma |
| Profile7  | 6  | DMD: Generic LED |

VPinball strives for accuracy so it renders the unlit segments and dots as grey, just as they'd appear on actual hardware. However, some might prefer a display with more "pop" where the unlit segments / dots are black instead. One way to do this is to use the sliders to change the red / green / blue values for the unlit segments / dots to `0` in the LiveUI. You'll need to do this for each of the profiles.

The other way to do this is change them directly in the VPinballX.ini file. For alphanumeric displays, look for the `[Alpha]` section of the `.ini` file and change the `ProfileXUnlitSegmentColor` value to `0` (or whatever color you want), where `X` is the corresponding profile number from the table above.

```
[Alpha]
; Color: Color of lit segments [Default: 0X001E96FF in 0X00000000 .. 0X00FFFFFF]
Profile1Color = 
; Unlit Color: Color of unlit segments [Default: 0X00404040 in 0X00000000 .. 0X00FFFFFF]
Profile1Unlit = 0
<snip>
```

For DMD displays, look for the `[DMD]` section of the `.ini` file and change the `ProfileXUnlitDotColor` value to `0` (or whatever color you want), where `X` is the corresponding profile number from the table above.

```
[DMD]
; Legacy Renderer: Use legacy DMD renderer [Default: 1]
Profile1Legacy = 
<snip>
; Unlit Dot Tint: Color of unlit dots [Default: 0X00404040 in 0X00000000 .. 0X00FFFFFF]
Profile1UnlitDotColor = 0
```