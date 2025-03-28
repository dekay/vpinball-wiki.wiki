<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->
# Optimizations for iOS, iPad, and Android

VPinball was written with PC Desktops and real Pinball Cabinets in mind. It is only recently with the advent of VPX Standalone that it became possible to run VPinball on a mobile phone or tablet. They can run VPinball surprisingly well on higher end devices, but they can look and run better when properly optimized.

## Table Packaging and Tweaking ##

There are three scenarios you'll come across.

### Scenario 1: Good To Go ###

Some tables will display their DMD on iOS, iPad or Android more or less "out of the box". Most of the time, these are tables that support a [VR](Glossary#vr) or [FSS](Glossary#fss) mode. [Total Nuclear Annihilation (Spooky 2017) VPW](https://vpuniverse.com/files/file/14359-total-nuclear-annihilation-spooky-2017-vpw/) (TNA) is a good example of this. Import the table into Visual Pinball [as described here](Running-On-iOS#importing-tables) and you're ready to play.

[Click here to see it in action!](img/optimizations/TNA-OutOfBox.mov")

Just because a table has VR or FSS mode doesn't necessarily mean it will run out of the box. It *might* need [a VBScript patch](https://github.com/jsm174/vpx-standalone-scripts) because of bugs in Wine. It *might* also need ROM files if the table is based on a real machine. TNA is an original table (meaning it was created from scratch) so it doesn't need ROMs. A table like [Harley Davidson](https://virtual-pinball-spreadsheet.web.app/game/QUpU0r4n/) *does* have a VR mode but it also needs ROMs to run, given that it is a recreation of a real table.

The next scenario discusses how to deal with ROM-based tables as part of the process for optimizing the display for phones and tablets.

### Scenario 2: Predefined Optimized Setups ###

In this scenario, community members have already done the work of optimizing the table for smaller devices. One primary source is the [VP L3SP4UL Settings Page](https://sites.google.com/view/l3sp4ul/home), a collection of settings for over 200 tables. They were generated on an iPhone 15 Pro Max so the table's graphics are perfectly adapted for its display, but they also work on other iPhone/iPad models and Android devices as well. Another source is work done by @gerhard_b and @Fas0 in the [#vpx-standalone-mobile](https://discord.com/channels/652274650524418078/1323445406524248090) channel on Discord.

Lets work through an example for "The Addams Family (Bally 1992)_Bigus(MOD) 2.1" done by L3SP4UL (it assumes the user is on iOS but Android would be similar). From [L3SP4UL's site](https://sites.google.com/view/l3sp4ul/home):

- tap on the Hamburger menu in the top left of the window
- tap on the `A-B` link to display those tables in that alphabetical range

<p align="center">
<img src="img/optimizations/L3SP4ULMenu.jpg" width="250" hspace="20">
<img src="img/optimizations/L3SP4UL-AB.jpg" width="250" hspace="20">
<img src="img/optimizations/L3SP4UL-Addams.jpg" width="250" hspace="20">
</p>

Each table has a picture with an underlined text link below it. The Addams Family table we're interested in is shown outlined in red in the image above. Each entry consists of 2 different links.

- Tapping the underlined text link (shown within the blue box in the image above) will open a new browser tab that takes you to the primary download source for that table. For our example, that is [this link on VPForums](https://www.vpforums.org/index.php?app=downloads&showfile=15459). Download this file.
- Tapping the image (shown within the green box in the image above) will open another new browser tab that takes you to the optimized settings for that table. For our example, that is [this Google Drive link](https://drive.google.com/file/d/1qpL6VChOv8qrd8WHQ6dvxUGJuYXUX7R1/view?usp=drive_link). You'll see a window like that show below displaying a number of files, but these are the contents of a single .zip file `The Addams Family (Bally 1992)_Bigus(MOD)2.1.zip` that you can get by clicking the icon at the top of the window. Download this file as well.

<p align="center">
<img src="img/optimizations/SettingsOnGoogleDrive.jpg" width="450">
</p>

Now we have two zip files. How do we put them together? First off...

- Extract `The Addams Family (Bally 1992)_Bigus(MOD)2.1.vpx.zip` into an empty folder of your choice to get a `.vpx` table that holds all of the table's artwork & sounds, as well as the original VBScript `.vbs` file that contains the game logic within a single file.
- Extract `The Addams Family (Bally 1992)_Bigus(MOD)2.1.zip` into the same folder as above to get a patched `.vbs` file and a `.ini` file. The `.ini` file holds the "Point Of View" (PoV) data that optimizes the display of the table for small form-factor devices like phones and tablets.

This Addam's Family table is [a recreation of a real one](https://en.wikipedia.org/wiki/The_Addams_Family_(pinball)) and so requires the original table's ROM files to run properly. Which ROM is needed can be figured out in a couple of ways. The first way is by searching the `.vbs` file for the text `cgamename`. If doing so, we'll find `Const cGameName = "TAF_L7"` as shown below.

```
...
Dim DayNight

'table init
Const cGameName = "TAF_L7"

Sub Table1_Init()
...
```
The second way is by [importing the table into VPinball](Running-On-iOS#importing-tables) and running it. The table will either fail to load or freeze up. You can then view the `vpinball.log` in *Settings* to get detailed error information. This will contain the name of the ROM it was looking for and failed to find. Again, the name of that ROM would be `TAF_L7` for our example.

So `TAF_L7` is the needed ROM. ROMs are protected by copyright and generally aren't distributed with the tables themselves so you'll have to search them out. Google will help you to find what you need. Good places to look include [archive.org](https://ia802301.us.archive.org/view_archive.php?archive=/30/items/vpinmame/roms/roms.zip), [VPUniverse.com](https://vpuniverse.com/), [VPForums.org](https://www.vpforums.org/), and [PinballNirvana.com](https://pinballnirvana.com/forums/). The last three of these four sites will require you to set up a free account before you can download anything.

> [!IMPORTANT]
>  ROMs are generally available in `.zip` format. **Never** unzip the ROM files. VPinball expects them to be in `.zip` format and won't find them otherwise.

Now we have a ROM `.zip` file, a `.vpx` table file, and a `.vbs` script file. What we also need *for any ROM-based table* are a couple of empty folders.

> [!IMPORTANT]
> Folder names are case sensitive.

- Create an empty `pinmame` folder within the folder that you extracted the `.zip` files downloaded earlier
- Open the `pinmame` folder and create one folder named `roms` and another named `nvram`
- Copy the ROM `TAF_L7.zip` into `pinmame/roms`

When you are done, your directory and its contents should look like this
```    
pinmame
  nvram
  roms
    TAF_L7.zip
The Addams Family (Bally 1992)_Bigus(MOD)2.1.ini
The Addams Family (Bally 1992)_Bigus(MOD)2.1.vbs
The Addams Family (Bally 1992)_Bigus(MOD)2.1.vpx
```

> [!NOTE]
> Notice how the `.ini`, `.vbs`, and `.vpx` files above all have the otherwise identical filename, including case and special characters? This is how VPinball associates different files for the same table and so it is *critical* that this convention be followed *exactly*.

> [!TIP]
> Some tables support alternate colored DMD displays and alternate sounds. If you might be interested in trying those out at some point, create two additional directories named `altcolor` and `altsound` inside the `pinmame` directory.

Now those files and directories need to be combined into a single file suitable for transferring to your phone or tablet [as described here](Running-On-iOS#importing-tables). When the table is run on your phone or tablet, the patched `.vbs` file will take priority over the one stored within the `.vpx` file downloaded from VPForums. In addition, the settings in the `.ini` file will be picked up to optimize the view settings for the device. The end result should look like this.

<p align="center">
<img src="img/optimizations/L3SP4UL-EndResult.jpg" width="200">
</p>

## Scenario 3. Generating an optimized .vpxz file without needing a predefined .vbs File.

> [!WARNING]
> This section is still TODO

For this example, we'll be using "The Addams Family - B&W mod (Bally 1992) 2.4.41" as our example. It again assumes the user is on iOS but Android would be similar.

!!! iOS - only !!!

- Download the `.vpx` file [from VPUniverse](https://vpuniverse.com/files/file/20836-the-addams-family-bw-mod-bally-1992-2441vpx/)
- Install the `.vpx` file (tap on the file's icon to open VisualPinball and confirm the import to install it)
- Copy the pinmame folder with subfolders (previous created)
  - open File-Explorer -> select "sort by Date"
  - open VisualPinball-Folder -> open the 1st UUID-Coded Folder, you'll see the just installed VPX-File
  - paste in the pinmame Folder with Subfolders
  - copy TAF_L7.zip into pinmame/roms (you should already have it from the Table done in Step 2)
  - start VisualPinball and play the just installed Table
     
!! iOS & Android !!

- Generate an empty Folder
- Download the `.vpx` file [from VPUniverse](https://vpuniverse.com/files/file/20836-the-addams-family-bw-mod-bally-1992-2441vpx/)
- Copy VPX-File into the empty Folder
- Copy the pinmame folder with subfolders (previous created) into the just generated Folder
- copy TAF_L7.zip into pinmame/roms (you should already have it from the Table done in Step 2)
- Select all Files and Folders inside this Folder and compress it -> `the-addams-family-bw-mod-bally-1992-2441.vpxz`
- Start VisualPinball, tap (+) and install the just generated VPXZ-File
     
## Scenario 4. Generating an optimized .vpxz file needing a modified .vbs File.

- Generate an empty Folder
- Download for Example -> `24 (Stern 2009)_Bigus(MOD) 2.0` [from VpForums](https://www.vpforums.org/index.php?app=downloads&showfile=15460)
- Copy VPX-File into the empty folder
- Copy the pinmame folder with subfolders (previous created) into the just generated folder
- Download the required ROM. For this table, you'll need a ROM named `twenty4_150.zip`. As explained above, ROM's are copyrighted and can't be linked here. You'll need to track it down on your own.
- Copy `twenty4_150.zip` into `pinmame/roms` (you should already have it from the Table done in Step 2)
- Select all files and folders inside this folder and compress it -> `24 (Stern 2009)_Bigus(MOD) 2.0.vpxz`
- Start Visual Pinball, tap (+) and install the just generated VPXZ-File
- Tap the just installed Table, hold it pressed, a Menu will pop up, select "extract VBS-Script"
  - open the Texteditor of your Choice e.g. "SUBTEXT", open the 1st UUID-Coded Folder, rename/append the VBS-Extension -> TXT // for Android-Users (iOS Users alternative) use WebServer, VBS-File can edited directly on the Device
  - open the former VBS-File
  - search the script for "LoadVPM". Just above that line, paste in the code below.
```
Dim UseVPMColoredDMD : UseVPMColoredDMD = True

Sub ImplicitDMD2_Init
   Me.x = 480
   Me.y = 2150
   Me.height = 200
   Me.rotX = 0
   Me.rotY = 0
   Me.rotZ = 0
   Me.color = RGB(255, 255, 255)
   Me.intensityScale = 1.5
   Me.visible = true
End Sub 
```
  - save Changes
  - if Extension was renamed, rename it back to VBS
  - start VisualPinball, tap 24 and have fun 😉

<p align="center">
<img src="https://github.com/user-attachments/assets/7bb4233c-e43d-4c48-8fed-70975528c862" width="250">
</p>

