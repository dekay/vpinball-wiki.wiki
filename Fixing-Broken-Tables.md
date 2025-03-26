## VPX Standalone Scripts

VPX Standalone makes use of Wine's VBScript engine to interpret the Visual Basic code that VPX tables are coded in. The Wine developers have done a tremendous job on their VBScript interpreter but bugs remain.

@jsm174's [VPX Standalone Scripts repository](https://github.com/jsm174/vpx-standalone-scripts) contains a large number of patches for tables broken by bugs in the VBScript interpreter...

## Installing a script

Visual Pinball supports 'sidecar' scripts. If a `.vbs` file with the same name as the table is put in the same directory as the table, then that script will be used instead of the embedded script. Installing a script from the script repository is a matter of finding the correct `.vbs` for your table and saving it next to the table. Taking [Batman 66 Stern Tribute](https://vpuniverse.com/files/file/6868-batman-66-stern-tribute%c2%a0/) as an example, [the corresponding directory](https://github.com/jsm174/vpx-standalone-scripts/tree/master/Batman66_1.1.0) in the [VPX Standalone Scripts repository](https://github.com/jsm174/vpx-standalone-scripts) contains three files:

- Batman66_1.1.0.vbs: This is the only file of the three you need to worry about to get a table working in Standalone. Place this file in the same directory as the `.vpx` file i.e. in the same directory as `Batman66_1.1.0.vpx`. The name is case-sensitive, so the only difference between the `.vpx` flename and the `.vbs` filename will be the extension.
- Batman66_1.1.0.vbs.original: this is the original VBScript code extracted from the table download that requires some kind of fix to work on Standalone. It is only there to generate the patch file that follows. Ignore the `.original` file if you just want to play the table.
- Batman66_1.1.0.vbs.patch: the `.patch` file is the difference between the original table and the fixed table. This file is only used to tell table developers how to get the next version of the table working on Standalone without modifications. Again, Ignore this `.patch` file if you just want to play the table.

## Extracting the script

Let's say you'd like to try your hand at fixing a table that doesn't work properly on Standalone. You first need to extract the `.vbs` script from the `.vpx` table file. There are two ways to do this. Assuming you have the BGFX version of VPinball installed, the first way is to use VPinball itself:

```
./VPinballX_BGFX -extractvbs <VPXPATH>
```

The second way is to install and use [vpxtool](https://github.com/francisdb/vpxtool). Vpxtool is faster and has other features that will help you get a table working.

```
vpxtool extractvbs <VPXPATH>
```

## Using Vpxtool to auto-fix issues

Vpxtool can patch some typical issues, but don't expect wonders.

```
vpxtool script patch <VPXPATH>
```

This will report applied fixes

_Most commands are also available in the vpxtool frontend._

## Using Vpxtool to generate patches

Currently this is only available in the frontend

![image](https://github.com/user-attachments/assets/3b252774-cb9e-434c-8b5d-38d7234bd6e4)

## VBScript Bug Tracker

VBScript bugs that affect VPinball and the workarounds for them [are tracked here](https://github.com/vpinball/vpinball/blob/master/standalone/docs/vbscript.md). VPinball Standalone syncs with Wine's upstream code as fixes are made. Standalone also carries its own workarounds for some bugs that are not yet fixed upstream.
