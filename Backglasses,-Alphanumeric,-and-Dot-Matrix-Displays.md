<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

> [!NOTE]
> This page is just getting off the ground. Much more detail to come.

## Table of Contents
- [Introduction](#introduction)
- [Backglasses](#vpinballs-structure)
- [Alphanumeric and Dot Matrix Displays](#dmds)
  - [Display Types](#display-types)
  - [Display Profiles](#display-profiles)

## Introduction

Backglasses, alphanumeric displays, and Dot Matrix Displays (DMDs) are a more complicated subject than you might think. A backglass displays some artwork and either an alphanumeric display or a DMD shows the player's score, what ball they're on, how many credits they have, and so on. Sounds simple, right?

Not really. First consider what the program is able to do:
- support everything from the first electromechanical pinball machines to those of the present day
- run on single screen setups on desktop, mobile, and VR
- run on real cabinets with (usually) two or three displays

All that flexibility introduces complexity with all of the permutations and combinations. Here are some examples.
- the older electromechanical machines like [8 Ball](https://virtualpinballspreadsheet.github.io/games?game=4Ty-Lm_X) had scores displayed on reels with numbers printed on them. These were built into the backglass itself and there was no separate dedicated display for scoring.
- machines like [Black Hole](https://virtualpinballspreadsheet.github.io/games?game=luHBfbwV) were similar, but the mechanical reels were replaced with LED displays
- [Police Force](https://virtualpinballspreadsheet.github.io/games?game=pIYCtQ5t) has a segmented alphanumeric display for scoring and related information but it is again embedded into the backglass.
- [F-14 Tomcat](https://virtualpinballspreadsheet.github.io/games?game=ckemo8oL) has a similar alphanumeric display as Police Force but it placed outside the backglass graphics
- [Terminator 2 - Judgement Day](https://virtualpinballspreadsheet.github.io/games?game=BunvWvh9) has a dot matrix display for scoring and graphics during the game that like F-14 Tomcat is placed outside the backglass graphics

We'll cover backglasses, alphanumeric displays, and DMDs all on one page because of their close relationship to each other.

## Backglasses

TODO

<a name="dmd"></a>
## Alphanumeric and Dot Matrix Displays

### Display Types

Early pinball machines displayed scoring and similar information to the player on alphanumeric segmented displays built from either vacuum flourescent displays or LEDs. Later machines adopted Dot Matrix Displays (DMDs) built from grids of individual LEDs, often in an aspect ratio of 4:1. DMDs added a lot of flexibility, allowing the display of dynamic graphical effects during gameplay on top of basic information like scoring. These pictures courtesy of [@jsm174](https://github.com/jsm174) show the two different display types.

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

**Alphanumeric Display Profiles**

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

**Dot Matrix Display Profiles**

| Name in .ini | Index | Name in LiveUI |
| :--- | :---: | :--- |
| Profile1  | 0  | DMD: Legacy VPX  | 
| Profile2  | 1  | DMD: Neon Plasma  |
| Profile3  | 2  | DMD: Red LED |
| Profile4  | 3  | DMD: Green LED |
| Profile5  | 4  | DMD: Yellow LED |
| Profile6  | 5  | DMD: Generic Plasma |
| Profile7  | 6  | DMD: Generic LED |

VPinball strives for accuracy so it renders the unlit segments and dots as grey, just as they'd appear on actual hardware like those pictures shown at the start of this section. However, some might prefer a display with more "pop" where the unlit segments / dots are black instead. One way to do this is to use the sliders to change the red / green / blue values for the unlit segments / dots to `0` in the LiveUI. You'll need to do this for each of the profiles.

The other way to do this is change them directly in the `VPinballX.ini` file. For alphanumeric displays, look for the `[Alpha]` section of the `.ini` file and change the `ProfileXUnlit` value to `0` (or whatever color you want), where `X` is the corresponding profile number from the "Alphanumeric Display Profiles" table above.

```
[Alpha]
; Color: Color of lit segments [Default: 0X001E96FF in 0X00000000 .. 0X00FFFFFF]
Profile1Color = 
; Unlit Color: Color of unlit segments [Default: 0X00404040 in 0X00000000 .. 0X00FFFFFF]
Profile1Unlit = 0
<snip>
```

For DMD displays, look for the `[DMD]` section of the `VPinballX.ini` file and change the `ProfileXUnlitDotColor` value to `0` (or whatever color you want), where `X` is the corresponding profile number from the "Dot Matrix Display Profiles" table above.

```
[DMD]
; Legacy Renderer: Use legacy DMD renderer [Default: 1]
Profile1Legacy = 
<snip>
; Unlit Dot Tint: Color of unlit dots [Default: 0X00404040 in 0X00000000 .. 0X00FFFFFF]
Profile1UnlitDotColor = 0
```