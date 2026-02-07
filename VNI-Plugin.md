<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

> [!IMPORTANT]
> Only unencrypted colorization files are supported.

The VNI-Plugin is a 2nd Plugin used for Altcolor.

## Plugin Setup

Here you will see how a table is or should be organized with its subfolders.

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

## Tested PAL & VNI Combinations

These Altcolors were tested on the mobile version on VPinball Standalone 10.8.1 shortly after the plugin's release and at least partially work. Most Links are taken from the [VisualPinball Spreadsheet](https://virtualpinballspreadsheet.github.io/games), others found following discussions on VPUniverse. If a link is missing, it's up to you to find it, but it might still be somewhere.  Note that an Altcolor available in Serum cROMc format might be a better choice than PAL & VNI.

![image](https://github.com/user-attachments/assets/58115fdc-9e6d-441b-ba10-9ff8dc1ed798)

* Aaron Spelling (Data East 1992)
* [Adventures of Rocky and Bullwinkle and Friends](https://vpuniverse.com/files/file/5598-adventures-of-rocky-and-bullwinkle-and-friends/?fbclid=IwVERTSAPsL3RleHRuA2FlbQIxMABzcnRjBmFwcF9pZAwzNTA2ODU1MzE3MjgAAR7JPHN3pu5VZyhHRDPknSulifws3MVGlL5CEcvTzvjheEoJv9kOyHFShfDI1w_aem_56PUaFlc3kUGzGL8vfqUUg)

![recording-2026-02-07-06-24-51-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/1e43c063-7056-4366-8f07-9c160681064d)

* [Apollo 13](https://vpuniverse.com/files/file/5780-apollo-13/)

![recording-2026-02-07-06-18-28-ezgif com-video-to-gif-converter (1)](https://github.com/user-attachments/assets/288ce48e-6d25-40f4-a44c-22623adf49d3)

* [Attack from Mars](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/AFM%20113b/afm_113b/)

![Attack from Mars](https://github.com/user-attachments/assets/6831a32b-3163-4b05-ba00-51c458efa255)

* [Austin Powers](https://vpuniverse.com/files/file/5690-austin-power/)

![recording-2026-02-07-06-09-58-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/37a573fa-ae92-48e4-b251-e9c1e3507d4b)

* [Baywatch](https://pinside.com/pinball/forum/topic/pin2dmd-colorization-of-baywatch?fbclid=IwVERTSAPsL81leHRuA2FlbQIxMABzcnRjBmFwcF9pZAwzNTA2ODU1MzE3MjgAAR7YpmMVs90fs13icPvJksbgEGMBhtVO9Njf84elXX9XbElBiWxa4bq0sYB-vg_aem_AGztzd_bRAJXwaK1oImmIw)

![baywatch](https://github.com/user-attachments/assets/08fbb12a-90c3-4dd6-93f2-6a00a2db50b0)

* [Batman - false Colors](https://vpuniverse.com/files/file/5777-batman-data-east-1991/)
* Batman Forever
* Bram Stoker's Dracula

![recording-2026-02-07-06-30-01-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/92664d07-f665-419a-88c6-314036c92886)

* Bushido

![recording-2026-02-07-07-22-54-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/56a534ea-2e26-4a0c-873b-352e0f2ee603)

* [Cactus Canyon](https://vpuniverse.com/files/file/10073-cactus-canyon-colorization-v-10-64-colors/)

![recording-2026-02-07-07-28-34-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/53a7ad01-efa3-4cdb-a883-18407c20e923)

* [Champions Pub](https://vpuniverse.com/files/file/8572-champion-pub-pin2dmd-64-colors/)

![recording-2026-02-07-07-36-16-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/1f82e01a-dfc7-4a88-9961-56c761dc68cb)

* Creature of the black Lagoon

![recording-2026-02-07-08-13-26-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/ae7ccd42-5943-4361-96cd-2644efc512b2)

* [CSI](https://mega.nz/folder/ENh1BS6R#7o4aoWeh3NfMiNfd-EY77Q)

![recording-2026-02-07-08-17-03-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/a1f80877-868d-4d52-bb35-ff8702dbd8e2)

* [Checkpoint - false or missing Colors](https://vpuniverse.com/forums/topic/3636-dataeast-checkpoint/)

![recording-2026-02-07-07-44-36-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/818f919c-9cf5-4bdb-a7ce-0712410b4dd9)

* [Cirqus Voltaire](https://vpuniverse.com/files/file/5912-cirqus-voltaire-bally-1997/) 

![recording-2026-02-07-08-05-54-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/fd0bacf5-af73-4b17-9a29-5c4f3de86f42)

* Congo

![recording-2026-02-07-07-58-12-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/fb0e3987-4b01-4c42-9e5d-65e55a125cd5)

* [Demolition Man](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/dm_h6/dm_h6/)

![recording-2026-02-07-08-28-07-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/167098fb-bebc-44e2-bfb8-5f9ff844c70c)

* Dirty Harry

![recording-2026-02-07-08-33-17-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/f2b598cf-c115-450f-b4bc-24251a13174a)

* The Flintstones

![recording-2026-02-07-08-37-06-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/a33e767a-1e47-4d7f-97f0-294fd0dc1979)

* [Frankenstein](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/frankst%20DMD-XL%20ONLY/frankst/)

![recording-2026-02-07-08-42-24-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/54e2bc78-0286-4683-ba98-b2312bd0ed7d)

* Fish Tales

![recording-2026-02-07-08-47-46-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/a7105955-e8cd-4953-9a0a-3bcd6d021d98)

* [Getaway, High Speed II](https://vpuniverse.com/files/file/5537-getaway-pin2dmd/)

![recording-2026-02-07-08-59-08-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/11a6d083-c626-495d-a7c2-67a09c0fc9eb)

* [Gilligan's Island](https://vpuniverse.com/files/file/5664-gilligans-island/)

![recording-2026-02-07-09-05-45-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/ad1eca36-4c89-461b-a4f7-ee917e5a1234)

* [Godzilla](https://vpuniverse.com/files/file/5569-godzilla-vpin/)

![recording-2026-02-07-09-09-37-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/dd37a776-058e-4a6d-a7a7-a65df26e5f4e)

* [Guns 'n Roses](https://vpuniverse.com/files/file/5564-guns-n-roses-data-east/)

![recording-2026-02-07-09-13-31-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/1c34a198-6515-429d-8c03-45910db0ab7a)

* [Hook - false Colors](https://vpuniverse.com/forums/topic/3656-data-east-hook-colorization/)

![recording-2026-02-07-11-53-56-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/e9901767-54c5-4faa-b9fb-91177ab04f08)

* ID4

![recording-2026-02-07-09-22-08-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/54c7949a-a980-4969-ae9f-53efbbb41578)

* Indiana Jones

![recording-2026-02-07-11-58-38-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/989fc5e4-dc46-4c6f-8285-0c301e93b551)

* Indiana Jones - the Pinball Adventure

![recording-2026-02-07-12-03-22-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/d946db05-672d-451b-aeb1-670d2f7b35ff)

* [Indianapolis 500](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Indianapolis/)

![recording-2026-02-07-10-00-20-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/b0bbe179-7f1c-4ac4-96c5-5046646247b2)

* Johnny Mnemonic

![recording-2026-02-07-10-12-05-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/4fe37bd4-60a5-423a-b2ed-3967c05a548d)

* [Judge Dreadd](https://vpuniverse.com/files/file/6305-judge-dredd-jd/)

![recording-2026-02-07-12-07-03-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/73d1d5c4-b8ef-4dad-996b-7c048d96a14e)

* [Junk Yard](https://vpuniverse.com/files/file/11697-junk-yard-williams-1996-dmd-64-colors-vpin/)

![recording-2026-02-07-12-13-22-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/0db76541-eeb3-40d9-a6bb-bc68c6406c04)

* [Jurassic Park Lost World](https://vpuniverse.com/forums/topic/7843-jurrasic-park-lost-world-wip/)

![recording-2026-02-07-12-19-28-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/6691612c-1472-4a4a-9491-55e1403c7cc9)

* [Jurassic Park](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/jupk%20513/) 

![recording-2026-02-07-12-27-15-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/5719452e-8a38-47df-8e29-8144d3f4db9a)

* [Last Action Hero](https://vpuniverse.com/files/file/5882-last-action-hero/)

![recording-2026-02-07-12-30-53-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/62a037f3-78c4-4d9f-a7ff-9a66e23a65a5)

* [Lethal Weapon 3](https://vpuniverse.com/files/file/5851-lethal-weapon-3-pin2dmd-for-virtual-machine-160/)

![recording-2026-02-07-12-34-29-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/96be0b4d-a9d0-4ec7-983d-c82f78601d1c)

* Lord of the Rings

![recording-2026-02-07-12-38-05-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/a68daa33-8804-4afc-929d-9f3fa70f4f9f)

* Mario Andretti

![recording-2026-02-07-12-41-28-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/098bc56c-d418-4f2c-8a09-7b80cc8b86bc)

* [Medieval Madness](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Mm%20109c/mm_109c/)

![recording-2026-02-07-12-47-33-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/28034875-2b64-4562-b686-baccb1edbee5)

* Monopoly

![recording-2026-02-07-12-51-05-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/bf68d873-c5d4-4fd2-ae2f-3b904ea81c72)

* [Monster Bash](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/mb_106b/mb_106b/)

![recording-2026-02-07-12-55-12-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/b39a6f34-5173-4cb4-a5cd-950522085514)

* Party Zone

![recording-2026-02-07-13-00-14-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/99b6b1b1-8079-428f-a717-57ce480c8cb2)

* Pirates of the Carrebean

![recording-2026-02-07-13-06-57-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/efbdadb3-ab84-46c9-bf5e-024d9f13a081)

* Popeye saves the World

![recording-2026-02-07-13-16-29-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/62c22836-1d83-4aca-a513-497e9ba35fec)

* [Ripleys belief it or not](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Rypleysf/ripleysf/)   [ Link 2 ](https://cloud.mail.ru/public/4J3M/4DBpcxhH7) 

![recording-2026-02-07-13-20-54-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/c02a39f3-3bda-4a28-8933-18cb742bc527)

* [Rollercoaster Tycoon](https://vpuniverse.com/files/file/5660-rollercoaster-tycoon/)

* Safe Cracker

![recording-2026-02-07-13-26-29-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/9c46be84-36ba-4e4a-b8c3-2e497c180608)

* Scared Stiff

![recording-2026-02-07-13-41-29-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/1d71d3b1-8cfc-4492-b25a-1425dd320d7c)

* Shaq Attaq 2

![recording-2026-02-07-13-45-35-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/8657bb12-3461-40ea-8be4-b1db751539f6)

* [Simpsons Pinball Party](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Simpprty/simpprty/)

![recording-2026-02-07-15-29-11-ezgif com-optimize](https://github.com/user-attachments/assets/b98397e1-2e15-42c1-974f-e5b1998b5502)

* [Sopranos](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Sopranof/sopranof/)

![recording-2026-02-07-15-33-17-ezgif com-optimize](https://github.com/user-attachments/assets/8b86212f-0174-489b-bfcb-0fd50d34360a)

* [Southpark](https://vpuniverse.com/files/file/5577-south-park-sega/)

![recording-2026-02-07-13-49-19-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/e555a41d-8ab6-4875-bc29-c34549fd60f4)

* Star Trek Limited Edition 


* [Star Trek Next Generation](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_non_patche/sttng_pin2dmd_1.02_vpin/)

![recording-2026-02-07-13-53-03-ezgif com-video-to-gif-converter](https://github.com/user-attachments/assets/5e91c241-ded3-4322-9768-f8d01a11b832)

* Starship Troopers 2

![recording-2026-02-07-14-34-53-ezgif com-optimize](https://github.com/user-attachments/assets/d14825be-bc87-4743-a095-b83c2f5d6129)

* [Star Wars](https://vpuniverse.com/files/file/5503-star-wars-data-east-colorization/)

![recording-2026-02-07-14-08-40-ezgif com-resize](https://github.com/user-attachments/assets/6092fe99-e849-47b5-aebd-6d4826b7af89)

* [Street Fighter 2](https://vpuniverse.com/files/file/5538-street-fighter-ii/)

![recording-2026-02-07-14-41-29-ezgif com-optimize](https://github.com/user-attachments/assets/1ad112d7-2f08-4836-bd8e-89b0efcef5bf)

* [Super Mario Brothers](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Smb3/smb3/)

![recording-2026-02-07-14-47-37-ezgif com-optimize](https://github.com/user-attachments/assets/3c90bc4e-923b-48f3-8d1a-3c890cfa3b2d)

* [Super Mario Mushroom](https://drive.google.com/drive/folders/10eXKRpVA0K1Vpi0Eafn0AA1MEgnYjH20)

![recording-2026-02-07-14-51-48-ezgif com-optimize](https://github.com/user-attachments/assets/bb871282-2b4e-4481-b026-7a37cebcd775)

* [Tales of Arabian Nights](https://vpuniverse.com/forums/topic/3711-tales-of-the-arabian-nights-colorization/)

![recording-2026-02-07-15-01-45-ezgif com-optimize](https://github.com/user-attachments/assets/e66e64e9-84f7-4527-9288-e1a966e4f0bf)

* [Tales of the Crypt](https://vpuniverse.com/files/file/5764-tales-from-the-crypt-data-east-1993/)

![recording-2026-02-07-14-57-14-ezgif com-optimize](https://github.com/user-attachments/assets/433f7ebb-b53b-49e7-8ef9-7bf5387e2559)

* Tee'd off

![recording-2026-02-07-15-06-46-ezgif com-optimize](https://github.com/user-attachments/assets/2c247bb1-6c23-42a2-b41a-1f60a6f34ef7)

* [Terminator 2](https://vpuniverse.com/files/file/5749-terminator-2-vp-files-by-malenko-and-endprodukt/)

![recording-2026-02-07-15-11-54-ezgif com-optimize](https://github.com/user-attachments/assets/93a07697-08ae-45b5-9f91-a0e2bcd56504)

* Terminator 3

![recording-2026-02-07-15-15-51-ezgif com-optimize](https://github.com/user-attachments/assets/02df8bf5-df67-453e-a9d9-f8e8fc56306f)

* [The Addams Family](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/Altcolor/TAF_1.16/)

![recording-2026-02-07-15-20-48-ezgif com-optimize](https://github.com/user-attachments/assets/1c346816-68c3-4ee0-807f-73cfb2278c89)

* [Theatre of Magic](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/tom_14hb/)

![recording-2026-02-07-15-42-51-ezgif com-optimize](https://github.com/user-attachments/assets/51cc40c9-cd1c-426a-a593-d54ec1839fd1)

* [The Shadow](https://vpuniverse.com/files/file/5586-the-shadow/)


* Twilight Zone

![recording-2026-02-07-15-51-46-ezgif com-optimize](https://github.com/user-attachments/assets/cd53493b-b569-4d1f-874c-b9fb61d76567)

* [White Water](https://vpuniverse.com/files/file/5755-white-water-by-endprodukt/)

![recording-2026-02-07-16-19-24-ezgif com-optimize](https://github.com/user-attachments/assets/fc3b2491-c068-43bb-a702-bdf167344dd4)

* Who dunit

![recording-2026-02-07-16-36-20-ezgif com-optimize](https://github.com/user-attachments/assets/321a055b-055c-445a-b33c-450916be004b)

* [World Cup Soccer](https://drive.google.com/file/d/1TSATRWXJHxkcAOF75MmtrqHPJzpOXveN/view?usp=drivesdk)

![recording-2026-02-07-16-28-27-ezgif com-optimize](https://github.com/user-attachments/assets/254ee44c-3b04-47c3-b96e-94e41b2ecd2f)

* World Poker Tour

* [WWF Royal Rumble](https://vpuniverse.com/files/file/5504-royal-rumble-data-east-colorization/)

![recording-2026-02-07-16-43-22-ezgif com-optimize](https://github.com/user-attachments/assets/89ee53db-1706-4496-aebe-f78fdc18d5dd)

* X-Files

![recording-2026-02-07-15-37-36-ezgif com-optimize](https://github.com/user-attachments/assets/b2a43ae4-70ff-4ca2-a6a8-0084b7e0bdd6)

* [X-Men Limited Edition](https://vpuniverse.com/files/file/5506-x-men-le-stern-colorization/) [Link 2](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/xmn_151/xmn_151/)



If you find missing files, feel free to add them here.