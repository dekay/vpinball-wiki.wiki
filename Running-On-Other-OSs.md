# Running Visual Pinball on Other Operating Systems #

Thanks to the hard work of many talented developers, Visual Pinball is now a (mostly) cross-platform application. It was initially developed in a branch known as "Standalone", referring to the fact that it does not have the Table Editor or Preferences GUI that the Windows version has. For some more background on how the Standalone branch came to be, check out [the Readme file for VPinball Standalone](https://github.com/vpinball/vpinball/blob/master/standalone/README.md), written by its main developer @jsm174.

Besides Windows, VPinball now runs on
  - Linux x64 ([more here](Running-On-Linux))
  - macOS, both ARM and x64 ([more here](Running-On-macOS))
  - iOS ([more here](Running-On-iOS))
  - Android, both ARM and legacy ARM ([more here](Running-On-Android))
  - Raspberry Pi 64bit ([more here](Running-On-Linux))

TODO Distinguish between officially and unofficially supported versions.

Prior to the 10.8 release, new Standalone features first appeared in its own branch of the code and were regularly merged into the main code base. Now, most of the new development for Standalone happens in VPinball's "master" branch, and you can see the latest changes [here](https://github.com/vpinball/vpinball/commits/master/).

TODO Create a feature table of the different versions

## Installation ##

The cross-platform versions became part of VPinball's official releases as of Version 10.8. You can find those releases [here on Github](https://github.com/vpinball/vpinball/releases) Scroll down a bit to the **Assets** section, where you might need to click on "Show all xx assets" to see the version for you.

If you are feeling like running more on the cutting edge, new releases are generated on every commit to the Master branch of the code. To get to those, go to project's [Github Actions page](https://github.com/vpinball/vpinball/actions), click on a recent commit, and scroll down a bit to find the latest release resulting from that commit.

> [!NOTE]
> You will need to be logged into Github to access these builds

> [!NOTE]
> A new build may not be created for a given commit for every platform if the change does not impact that platform. Try a few different ones if need be.

If you wish, you can also compile the code from source. Instructions for doing so for any of its supported platforms [are on Github](https://github.com/vpinball/vpinball/blob/master/make/README.md).

## Tools ##

A number of tools and fixes have been developed by the Visual Pinball community to help make life easier for those running on other platforms. Here are a few.

  - **[vpxtool](https://github.com/francisdb/vpxtool)** is something of a terminal-based Swiss Army knife for Visual Pinball. Written by @francisdb, it's features include:
    - commands that let you work with VPinball's `.vpx` format (list the files it contains, tell you what ROMs the table might require, extract the Visual Basic table script from the file, etc)
    - tools to help automatically patch a file to work around bugs in the winescript engine that the Standalone version depends on to run the table's coded in Visual Basic
    - a text-based frontend for launching tables
  - **[DMD Config](https://github.com/Le-Syl21/dmd-config/tree/main)** by @Le-Syl21 is a tool to analyze DirectB2S FullDMD files and automatically generate DMD (Dot Matrix Display) placement configurations for your virtual pinball cabinet.
  - **[VPX GUI Tools for Linux](https://github.com/surtarso/vpx-gui-tools)** by @surtarso is a GUI tool for launching VPX tables, editing the settings in the `VPinballX.ini` file, extracting VBS scripts and more with "just a mouse click". It has [its own wiki](https://github.com/surtarso/vpx-gui-tools/wiki/Visual-Pinball-X-on-Debian-Linux) where you can learn a lot more.
  - **[VPX Standalone Scripts](https://github.com/jsm174/vpx-standalone-scripts)** is a set of table patches to work around bugs in the winescript engine mentioned above that are triggered by the Visual Basic code in some tables. There are *very few* non-PUP tables that won't run on the Standalone version of Visual Pinball, either out of the box with one of these patches.
  - **[Visual Pinball L3SP4UL Settings](https://sites.google.com/view/l3sp4ul/home)** is a collection of settings for over 200 (!) tables painstakingly created by Discord's @L3SP4UL that strives for the ideal Point-Of-View and perfect scaling settings for the mobile versions of Visual Pinball.

## Where To Go For Help ##

Probably the best place to get help is on the [Virtual Pinball Discord](https://discord.gg/XcdAv6XgE2). Start by looking in the [vpx-standalone channel](https://discord.com/channels/652274650524418078/1076655472846831667) for PC or the [vpx-standalone-mobile channel](https://discord.com/channels/652274650524418078/1323445406524248090) for iOS and Android.
