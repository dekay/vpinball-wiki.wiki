This YouTube video is a little long, but it covers absolutely all the basics a Mac user needs to know to get up and running: https://www.youtube.com/watch?v=MZbTrniZ08A

Mac Setup Notes:
If you are using the latest build available from the Releases tab: contrary to the File Layout.md file in the documentation, the VPX support files do not live in ~/<user>/Library/Application Support/VPX. Instead they live in ~/.vpinball and it is here you will find things like the .ini file. If you are using a more recent build accessed via the Actions tab, the described Library file structure will be created.

This app requires the standalone file structure but doesn't have the ability to edit .vpx files, which can make it challenging to identify exactly what roms are required to be inside the folder for a given table. I've therefore created a "pinmame template folder" for lack of a better word. This is just a folder that contains an empty nvram folder, and a simlink to a roms folder that contains all the roms used by pinmame. When setting up a new table I just paste the template folder into it, thus ensuring that every table will have every rom.

If you don't know how to do this, follow these steps:
1. Create a folder called "roms" somewhere out of the way.
2. Create a new folder called "pinmame" near your Tables directory.
3. `cd` into the pinmame folder and create a folder inside it called "nvram".
4. Now type the following: `ln -s path/to/ROMS/directory/ roms`

Now, when you install a new table, just copy and paste the "pinmame" folder into it.
