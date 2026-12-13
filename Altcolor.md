<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

## Table of Contents
- [Introduction](#introduction)
- [PAL](#pal)
- [PAL With Patched ROM](#pal-with-patched-rom)
- [VNI Plugin](#vni-plugin)
  - [VNI Plugin Setup](#vni-plugin-setup)
  - [Tested PAL & VNI Combinations](#tested-pal--vni-combinations)
- [PAC](#pac)
- [Serum Plugin](#serum-plugin)

## Introduction

AltColor provides a means for creating alternate color or multicolor DMD displays for a table that was originally created with a monochromatic display with a fixed color. There are a variety of Altcolor options available for VPinball.

* The simplest version is [PAL](#pal), where you have an additional color palette with four colors used for the ROM. 
* Then there are [SAM color patched ROMs](#pal-with-patched-rom). Here you need a patched ROM and the corresponding PAL file
* Next there is [PAL & VNI](#vni-plugin) that use a pair of files to provide Altcolor
* [PAC](#pac) is an encrypted Version of PAL & VNI. It is *not* open source and therefore not supported by the built-in plugin system used in VPinball. However, there are two workarounds availabe: 
  * decrypt the PAC file and get a PAL & VNI file pair
  * use a third-party PAC plugin (Windows only)
* Last but not least, there is [Serum](#serum-plugin) and its `cROMc` format. This is the most modern version of Altcolor for which new colorizations are being actively created, and given that the format is open source, *is* natively supported by VPinball's built-in plugin system.

## PAL

A PAL is a color palette which contains four colors used to color the ROM. You can use these PAL files but they are manufacturer dependent: a Stern PAL might not work with Bally, for example. The result will be wrong colors.

[Here an example](https://youtu.be/-CNSXpFQcK4?is=YQ_Ndyl9M9PW1n1n) showing Harley Davidson in action.

## PAL With Patched ROM

This kind of Altcolor consist of a patched ROM and a corresponding PAL. The patched ROMs can usually be identified by a "c" at the end of the filename e.g. `st_161hc.zip` is a patched `st_161h.zip`.

To get the benefit of a patched ROM you must have the corresponding PAL. Without the PAL, a patched ROM acts the same as an unpatched ROM. Two examples are linked in the list below: Shrek and Star Trek LE.

* AC/DC Pro - Author: [@pinballmike](https://vpuniverse.com/profile/32731-pinballmike/) - [Vpin Download](https://vpuniverse.com/files/file/5179-acdc-pro-170/) 
* AC/DC Premium & LE - Author: [@pinballmike](https://vpuniverse.com/profile/32731-pinballmike/) - [Vpin Download](https://vpuniverse.com/files/file/5180-acdc-premium-170/)
* Avengers - Author: [@sharkky](https://vpuniverse.com/profile/8747-sharkky/) 
* Big Buck Hunter - Author: [@sharkky](https://vpuniverse.com/profile/8747-sharkky/) 
* CSI - Unknown Status
* Metallica Pro - Author: [@pinballmike](https://vpuniverse.com/profile/32731-pinballmike/) 
* Metallica LE - Author: [@pinballmike](https://vpuniverse.com/profile/32731-pinballmike/) 
* Mustang Pro - Author: [@sharkky](https://vpuniverse.com/profile/8747-sharkky/) 
* Mustang LE - Author:  [@sharkky](https://vpuniverse.com/profile/8747-sharkky/) 
* Sharkey's Shootout - Unknown Status
* [Shrek](https://youtu.be/ZSne2CRJ0qE?is=r90mlCy8jQ5OFL6e) - Author: Toon
* Spiderman VE - Author: [@sharkky](https://vpuniverse.com/profile/8747-sharkky/)
* [Star Trek Pro](https://youtu.be/EEAiV6OBmmM?is=siMl4Cfw2PB1RP-q) - Author: [@sharkky](https://vpuniverse.com/profile/8747-sharkky/)
* Star Trek Premium & LE - Author: [@sharkky](https://vpuniverse.com/profile/8747-sharkky/)

## VNI Plugin

> [!IMPORTANT]
> Only unencrypted colorization files are supported by VPinball's built-in plugin system. The encrypted PAC colorization format discussed in the next section require workarounds should you choose to go that route.

The VNI Plugin is a third method used for Altcolor.

### VNI Plugin Setup

Please refer to [this section of the File Layout page](File-Layout#the-vni-DMD-Colorization-subdirectory) on how to organize your files for the VNI Plugin. An example of getting the VNI colorization for Monster Bash is provided there as well.

### Tested PAL & VNI Combinations

These Altcolors were tested on the mobile version on VPinball Standalone 10.8.1 shortly after the plugin's release and at least partially work. Most links are taken from the [VisualPinball Spreadsheet](https://virtualpinballspreadsheet.github.io/games). Others were found following discussions on VPUniverse. If a link is missing, it's up to you to find it, but it might still be available somewhere.  Note that an Altcolor available [in the newer Serum format](#serum-plugin) might be a better choice than PAL & VNI.

![ezgif com-jpg-to-webp-converter (1)](https://github.com/user-attachments/assets/2014784d-6712-4db9-b988-74188d84c34e)

* Aaron Spelling (Data East 1992)
* [Adventures of Rocky and Bullwinkle and Friends](https://vpuniverse.com/files/file/5598-adventures-of-rocky-and-bullwinkle-and-friends/?fbclid=IwVERTSAPsL3RleHRuA2FlbQIxMABzcnRjBmFwcF9pZAwzNTA2ODU1MzE3MjgAAR7JPHN3pu5VZyhHRDPknSulifws3MVGlL5CEcvTzvjheEoJv9kOyHFShfDI1w_aem_56PUaFlc3kUGzGL8vfqUUg)

![ezgif com-optimize](https://github.com/user-attachments/assets/52a35623-dec0-4362-b33a-e6ad4d99c602)

* [Apollo 13](https://vpuniverse.com/files/file/5780-apollo-13/)

![ezgif com-optimize (1)](https://github.com/user-attachments/assets/c28ba339-4ec0-4353-87f5-a2625c4c2816)

* [Attack from Mars](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/AFM%20113b/afm_113b/)

![ezgif com-optimize (2)](https://github.com/user-attachments/assets/40c2dab6-0cb8-4104-bced-00084df9f8fa)

* [Austin Powers](https://vpuniverse.com/files/file/5690-austin-power/)

![ezgif com-optimize (3)](https://github.com/user-attachments/assets/ae590fff-850a-4345-8496-3fdad299b288)

* [Baywatch](https://pinside.com/pinball/forum/topic/pin2dmd-colorization-of-baywatch?fbclid=IwVERTSAPsL81leHRuA2FlbQIxMABzcnRjBmFwcF9pZAwzNTA2ODU1MzE3MjgAAR7YpmMVs90fs13icPvJksbgEGMBhtVO9Njf84elXX9XbElBiWxa4bq0sYB-vg_aem_AGztzd_bRAJXwaK1oImmIw)

![ezgif com-optimize (4)](https://github.com/user-attachments/assets/13ab8afc-c208-4131-b866-acc9857dc00c)

* [Batman](https://vpuniverse.com/files/file/5777-batman-data-east-1991/)

![recording-2026-02-07-18-33-58-ezgif com-optimize](https://github.com/user-attachments/assets/d63d16dd-0476-41d9-8a4a-4d013882f9ab)

* Batman Forever

![recording-2026-02-07-18-38-41-ezgif com-optimize](https://github.com/user-attachments/assets/9bdf3ba4-c03e-4193-a42e-2159e1aa9101)

* Bram Stoker's Dracula

![ezgif com-optimize (5)](https://github.com/user-attachments/assets/32d7a71f-b4dd-4d8d-b5a0-c0f34addd514)

* Bushido

![ezgif com-optimize (6)](https://github.com/user-attachments/assets/9c5e75de-7416-4b68-a08b-b16680d1d63b)

* [Cactus Canyon](https://vpuniverse.com/files/file/10073-cactus-canyon-colorization-v-10-64-colors/)

![ezgif com-optimize (7)](https://github.com/user-attachments/assets/28729c2d-e40a-4317-8364-430fc4e34b34)

* [Champions Pub](https://vpuniverse.com/files/file/8572-champion-pub-pin2dmd-64-colors/)

![ezgif com-optimize (8)](https://github.com/user-attachments/assets/7c67765e-8424-4db2-9e2d-1b56e5ca2870)

* Creature of the black Lagoon

![ezgif com-optimize (9)](https://github.com/user-attachments/assets/b5be23cf-6b21-4906-87d0-399f753d0848)

* [CSI](https://mega.nz/folder/ENh1BS6R#7o4aoWeh3NfMiNfd-EY77Q)

![ezgif com-optimize (10)](https://github.com/user-attachments/assets/8052fd8a-8ea4-4221-9d5c-618774405e2f)

* [Checkpoint](https://vpuniverse.com/forums/topic/3636-dataeast-checkpoint/)

![ezgif com-optimize (11)](https://github.com/user-attachments/assets/0a05eb59-2898-470f-901a-a31914c10c6b)

* [Cirqus Voltaire](https://vpuniverse.com/files/file/5912-cirqus-voltaire-bally-1997/) 

![ezgif com-optimize (12)](https://github.com/user-attachments/assets/8d2660f5-d0c4-4e20-8c11-da6595f8bf05)

* Congo

![ezgif com-optimize (13)](https://github.com/user-attachments/assets/ac667644-d90b-4336-9b7d-63f5adad48e3)

* [Demolition Man](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/dm_h6/dm_h6/)

![ezgif com-optimize (14)](https://github.com/user-attachments/assets/8a8fabf5-ebb5-4c26-9be9-549ec209d4fd)

* Dirty Harry

![ezgif com-optimize (15)](https://github.com/user-attachments/assets/8f93d5aa-1a83-402e-9103-26e17b4d6653)

* The Flintstones

![ezgif com-optimize (16)](https://github.com/user-attachments/assets/b0892bf7-d0fb-40d7-8333-bdeb638925df)

* [Frankenstein](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/frankst%20DMD-XL%20ONLY/frankst/)

![ezgif com-optimize (17)](https://github.com/user-attachments/assets/fa2ed094-04a1-4006-81ac-bab47312b61c)

* Fish Tales

![ezgif com-optimize (18)](https://github.com/user-attachments/assets/1a4fc3be-50bd-448c-bc0a-3ba5145f6711)

* [Getaway, High Speed II](https://vpuniverse.com/files/file/5537-getaway-pin2dmd/)

![ezgif com-optimize (19)](https://github.com/user-attachments/assets/cf2259db-1c43-44de-af7f-d2bca7bc53d3)

* [Gilligan's Island](https://vpuniverse.com/files/file/5664-gilligans-island/)

![ezgif com-optimize (20)](https://github.com/user-attachments/assets/90804897-2e8f-4199-a2b1-e56128ceb62d)

* [Godzilla](https://vpuniverse.com/files/file/5569-godzilla-vpin/)

![ezgif com-optimize (21)](https://github.com/user-attachments/assets/b4d0d8e5-32a3-4308-9281-dda426becc43)

* [Guns 'n Roses](https://vpuniverse.com/files/file/5564-guns-n-roses-data-east/)

![ezgif com-optimize (23)](https://github.com/user-attachments/assets/da260f9e-af4e-44f7-8791-f703fd67843a)

* [Hook](https://vpuniverse.com/forums/topic/3656-data-east-hook-colorization/)

![ezgif com-optimize (22)](https://github.com/user-attachments/assets/ace290d6-e6e4-4101-b0e7-72ed96fa44eb)

* ID4

![ezgif com-optimize (24)](https://github.com/user-attachments/assets/4ac7a27f-a494-4e03-bf71-8431030e524a)

* Indiana Jones

![ezgif com-optimize (25)](https://github.com/user-attachments/assets/419806e1-83c6-4fdb-a491-ff5125f9ceac)

* Indiana Jones - the Pinball Adventure

![ezgif com-optimize (26)](https://github.com/user-attachments/assets/ffd06a32-f734-40b5-bf76-0830a6b3b28b)

* [Indianapolis 500](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Indianapolis/)

![ezgif com-optimize (27)](https://github.com/user-attachments/assets/d887c396-5658-4dba-9e2d-51726bfb1a7d)

* Johnny Mnemonic

![ezgif com-optimize (28)](https://github.com/user-attachments/assets/0273d148-aa94-4ceb-a847-bb96c4fc2c48)

* [Judge Dreadd](https://vpuniverse.com/files/file/6305-judge-dredd-jd/)

![ezgif com-optimize (29)](https://github.com/user-attachments/assets/3ae50886-bb09-4293-86de-5b7df308e784)

* [Junk Yard](https://vpuniverse.com/files/file/11697-junk-yard-williams-1996-dmd-64-colors-vpin/)

![ezgif com-optimize (30)](https://github.com/user-attachments/assets/5f8219e7-1d3e-49dd-bc48-2bd6cbc44a68)

* [Jurassic Park Lost World](https://vpuniverse.com/forums/topic/7843-jurrasic-park-lost-world-wip/)

![ezgif com-optimize (31)](https://github.com/user-attachments/assets/ed607bb8-cd4a-4c05-b75f-a160ec5f64ba)

* [Jurassic Park](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/jupk%20513/) 

![ezgif com-optimize (32)](https://github.com/user-attachments/assets/0536d63d-1463-4c36-8b7f-2d1ed31ed3ca)

* [Last Action Hero](https://vpuniverse.com/files/file/5882-last-action-hero/)

![ezgif com-optimize (33)](https://github.com/user-attachments/assets/82cd0310-5573-4911-a5d8-0c4219986e27)

* [Lethal Weapon 3](https://vpuniverse.com/files/file/5851-lethal-weapon-3-pin2dmd-for-virtual-machine-160/)

![ezgif com-optimize (34)](https://github.com/user-attachments/assets/0a7851af-1d22-4496-8371-080ff93ef940)

* Lord of the Rings

![ezgif com-optimize (35)](https://github.com/user-attachments/assets/8c34ddb7-f62a-4576-802b-1591eafbe2e6)

* Mario Andretti

![ezgif com-optimize (36)](https://github.com/user-attachments/assets/4efdf62b-2f5e-49cc-940c-a5d4c2bf40d7)

* [Maverick (no Color)](https://drive.google.com/drive/folders/1nu8tkQR6kAZ4ULuXcTMFrCvy0QHvFa4l)

![recording-2026-02-08-13-11-08-ezgif com-optimize (1)](https://github.com/user-attachments/assets/320070f5-945f-4c6c-ad47-67f088e0403f)

* [Medieval Madness](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Mm%20109c/mm_109c/)

![ezgif com-optimize (37)](https://github.com/user-attachments/assets/3715ebf7-474a-473c-a2ad-b7a0a77a85eb)

* Monopoly

![ezgif com-optimize (38)](https://github.com/user-attachments/assets/8792b7cb-8f56-4956-adb3-3bb934766e33)

* [Monster Bash](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/mb_106b/mb_106b/)

![ezgif com-optimize (39)](https://github.com/user-attachments/assets/e35582fe-89a4-4134-8c5c-916581029f3c)

* Party Zone

![ezgif com-optimize (40)](https://github.com/user-attachments/assets/8e086414-6626-4bd3-9c73-dc40dc683ce8)

* Pirates of the Carrebean

![ezgif com-optimize (41)](https://github.com/user-attachments/assets/7a7e956b-f8f9-492a-a180-121fdabb4125)

* Popeye saves the World

![ezgif com-optimize (42)](https://github.com/user-attachments/assets/0b4bac53-f40d-4a3f-98eb-97292f00b376)

* [Ripleys belief it or not](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Rypleysf/ripleysf/)   [ Link 2 ](https://cloud.mail.ru/public/4J3M/4DBpcxhH7) 

![ezgif com-optimize (43)](https://github.com/user-attachments/assets/19683750-c27e-4843-adbc-6563fa638f21)

* [Rollercoaster Tycoon](https://vpuniverse.com/files/file/5660-rollercoaster-tycoon/)

* Safe Cracker

![ezgif com-optimize (44)](https://github.com/user-attachments/assets/5b85171e-6d1e-41ea-91be-7d17c63134d5)

* Scared Stiff

![ezgif com-optimize (45)](https://github.com/user-attachments/assets/2f045609-cdab-4ee8-8f4c-d07b7e0c3572)

* Shaq Attaq 2

![ezgif com-optimize (46)](https://github.com/user-attachments/assets/b1f52638-0f16-4552-ba4a-6853c2f7cd28)

* [Simpsons Pinball Party](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Simpprty/simpprty/)

![recording-2026-02-07-15-29-11-ezgif com-optimize](https://github.com/user-attachments/assets/b98397e1-2e15-42c1-974f-e5b1998b5502)

* [Sopranos](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/Sopranof/sopranof/)

![recording-2026-02-07-15-33-17-ezgif com-optimize](https://github.com/user-attachments/assets/8b86212f-0174-489b-bfcb-0fd50d34360a)

* [Southpark](https://vpuniverse.com/files/file/5577-south-park-sega/)

![ezgif com-optimize (47)](https://github.com/user-attachments/assets/762795da-0a2c-406c-98a5-650b4dc190f1)

* Spiderman Classic (no Colors)

![recording-2026-02-08-14-27-51-ezgif com-optimize](https://github.com/user-attachments/assets/2fe612ee-1029-4330-80f6-52cfa46f333e)

* [Star Trek Next Generation](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_non_patche/sttng_pin2dmd_1.02_vpin/)

![ezgif com-optimize (48)](https://github.com/user-attachments/assets/5e535f1b-0556-42e0-ae45-0b2f2b000491)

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

* Teenage Mutant Ninja Turtles

![recording-2026-02-08-12-49-37-ezgif com-optimize](https://github.com/user-attachments/assets/b8d6bef0-405d-453a-9ca8-367acfd68577)

* [Terminator 2](https://vpuniverse.com/files/file/5749-terminator-2-vp-files-by-malenko-and-endprodukt/)

![recording-2026-02-07-15-11-54-ezgif com-optimize](https://github.com/user-attachments/assets/93a07697-08ae-45b5-9f91-a0e2bcd56504)

* Terminator 3

![recording-2026-02-07-15-15-51-ezgif com-optimize](https://github.com/user-attachments/assets/02df8bf5-df67-453e-a9d9-f8e8fc56306f)

* [The Addams Family](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/Altcolor/TAF_1.16/)

![recording-2026-02-07-15-20-48-ezgif com-optimize](https://github.com/user-attachments/assets/1c346816-68c3-4ee0-807f-73cfb2278c89)

* [Theatre of Magic](https://montetoncab.fr/leslipdejoane/Pincab/Medias/VPX/rom_color_pour_VPX_4_et_16_couleurs/DMD_Colorisee_patche/DMD_Colorise_16_color/tom_14hb/)

![recording-2026-02-07-15-42-51-ezgif com-optimize](https://github.com/user-attachments/assets/51cc40c9-cd1c-426a-a593-d54ec1839fd1)

* [The Shadow](https://vpuniverse.com/files/file/5586-the-shadow/)

![recording-2026-02-07-18-41-26-ezgif com-optimize](https://github.com/user-attachments/assets/ce13763f-6aab-4e65-b749-747299439b90)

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

![recording-2026-02-07-18-45-48-ezgif com-optimize (1)](https://github.com/user-attachments/assets/65bc63b8-81b8-40e5-bb33-fead0eb9ffb4)

If you find missing files, feel free to add them here.

## PAC

PAC is the fourth type of Altcolor. As discussed [in the Introduction](#Introduction), it is not supported by the plugins included with the VPinball software. To use PAC files, you either need to:
- use an out-of-tree PAC plugin (Windows only)
- find a way to decrypt the PAC file to create a PAL and VNI file pair that can in turn be used with the [VNI Plugin](#vni-plugin). The method for doing so won't be discussed here in consideration of the position taken by the VPinball devs.

[Here's an example](https://youtu.be/ni6jMqMBKzg?is=c9uq5GtxP76y9WzO) showing a decrypted PAC file for Johnny Mnemonic running with the VNI Plugin built into VPinball.

## Serum Plugin

Please refer to [this section of the File Layout page](File-Layout#the-serum-DMD-Colorization-subdirectory) on how to organize your files for the Serum Plugin. An example of getting the Serum colorization for AC/DC Luci is provided there as well.

There are two Serum file formats you might come across: `.crz` and `.cromc`. The `.crz` formats are the original version and took up a lot of memory and disk space. The new `.cromc` is *much* more efficient. Note that support for the older `.crz` format [was dropped in VPinball 10.9+ in December 2026](https://github.com/vpinball/vpinball/commit/ff6a338bb08bd5b2f34804c7689eddc32c2a6902).

You might come across instances where the regular DMD looks fine but the individual dots are barely distinct on a Serum-colored DMD. This might cause artifacting as well. In the picture below, the regular DMD display is on the left and the equivalent Serum-colored DMD is on the right.

![Regular DMD (Left) vs Serum (Right)](img/displays/RegularDMDvsSerum.jpg)

It turns out that some Serum colorizations have a built in HD format that should be disabled to match the lower pixel density of the original. To do this:
- select `F12` to bring up the LiveUI and then navigate to the Serum Plugin settings screen.
- select `Disabled Sized` and change it from `None` to `32px height` (or `64px height` if you prefer)
- save the changes, either globally or for the current table
- Toggle the plugin's `Enable` setting Off and On for the changes to take effect.

![Set Serum Pixel Height](img/displays/SerumDisableSize.jpg)

The picture below shows the difference between 32px (left) and 64px (right).

![Serum 32px Height (Left) vs 64px Height (Right)](img/displays/Serum32vs64.jpg)
