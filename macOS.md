Mac Setup Notes:

Contrary to the File Layout.md file in the documentation, the VPX support files do not live in ~/<user>/Library/Application Support/VPX. Instead they live in ~/.vpinball and it is here you will find things like the .ini file.

This app requires the standalone file structure but doesn't have the ability to edit .vpx files, which can make it challenging to identify exactly what roms are required to be inside the folder for a given table. I've therefore created a "pinmame template folder" for lack of a better word. This is just a folder that contains an empty nvram folder, and a symlink to a roms folder that contains all the roms used by pinmame. When setting up a new table I just paste the template folder into it, thus ensuring that every table will have every rom.
