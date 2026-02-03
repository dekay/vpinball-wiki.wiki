<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

> [!IMPORTANT]
> Only unencrypted colorization files are supported.

The VNI-Plugin is a 2nd Plugin used for Altcolor.

Here you will see how a table is or should be organized with his Subfolders.

```
Table Name (Manufacturer Year)/              <= We created a dedicated folder to hold all the files for this table
├── Table file v1.1.vpx                      <= This is the main VPX file
├── Table file v1.1.ini                      <= This file holds the table setting overrides
├── Table file v1.1.vbs                      <= For some reason, we decided to override the table script by a custom script
├── Table file v1.1.scv                      <= ScoreView plugin will use this layout file if present (otherwise defaulting to its global scoreview folder)
├── Table file v1.0.vpx                      <= For example, we decided to keep an older version for reference
├── Table Name (Manufacturer Year).directb2s <= We chose to name the backglass after the folder name, as it is shared between all table versions
├── Table Name (Manufacturer Year).info      <= This is an information file to store frontend datas, we decided to name after the folder name (not directly linked to VPX, see below)
├── Installation.txt                         <= Additional file the table authors decided to include
├── Rulesheet.pdf                            <= Additional file the table authors decided to include
├── altsound/                                <= AltSound plugin will look here for altsound datas
│   └── xxx
│       └── ...
├── cache/                                   <= VPX cache some informations for smoother play, they will be stored here
│   └── ...
├── medias/                                  <= This is a common folder to store frontend files (not directly linked to VPX, see below)
│   ├── (Backglass) Table Name (Manufacturer Year).mp4
│   ├── (Playfield) Table Name (Manufacturer Year).mp4
│   ├── (Wheel) Table Name (Manufacturer Year).apng
│   └── ...
├── music/                                   <= Folder from which music are loaded when script use the PlayMusic command
│   ├── Multiball Theme.ogg
│   └── ...
├── pinmame/                                 <= PinMAME plugin will look here for rom & nvram files
│   ├── roms/
│   │   ├── xxx.zip
│   │   └── yyy.zip
│   └── nvram/
│       ├── xxx.nv
│       └── yyy.nv
├── pupvideos/                               <= PinUp player plugin will look here for pinup videos
│   └── xxx
│       └── ...
├── scripts/                                 <= When a table loads additional script, they are searched here as well as in core script folder
│   └── ...
├── serum/                                   <= Serum plugin will look here for colorization files
│   └── xxx
│       └── xxx.crz
├── vni/                                     <= VNI plugin will look here for colorization files
│   └── xxx
│       └── xxx.pal
│       └── xxx.vni
├── Table Name.UltraDMD/                     <= Folder with FlexDMD or UltraDMD content (name is directly defined in the table script)
│   └── ...
└── user/                                    <= VPX stores values saved from script in this folder
    └── VPReg.stg
```

For Example "Adventures of Rocky and Bullwinkle and Friends (Data East 1993) v1.06", Table uses a Rom named "**rab_320**". 
To use this Table with Altcolor, we need a vni Folder next to the VPX-File.
Inside the vni Folder, we need a Folder named like the Rom, here **rab_320**.
Inside the **rab_320** Folder the altcolor Files are stored. The Files must have the same Name as the Rom. In this Case they are named **rab_320.pal** and **rab_320.vni**.
> [!IMPORTANT] 
> Files can be named as on a usual VisualPinball Installation pin2dmd.vni and pin2dmd.pal.
> Also you can use pinmame/Altcolor/romname to put the Files in.

If you have done everything right, it should look like this -> 
![25724](https://github.com/user-attachments/assets/61893841-21e6-48c9-acff-fd737e2b71ad)

Here you will find a [List](https://github.com/dekay/vpinball-wiki/wiki/Tested-PAL-&-VNI-Combinations-for-use-with-VisualPinball-Standalone-(Mobile)) with (partialy) working PAL&VNI Combinations.

