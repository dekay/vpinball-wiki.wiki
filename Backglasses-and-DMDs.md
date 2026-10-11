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

VPinball supports eight different display profiles for alphanumeric displays and seven different display profiles for DMDs. Selecting F12 to bring up the LiveUI and selecting `Alpha/DMD Profile Settings` allows you to select a profile for editing.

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
