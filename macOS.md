<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

## Getting Started

For the most part, the Mac version of VPinball works just like it does on other operating systems so much of the content on this wiki will be applicable.

[This YouTube video from Major Frenchy](https://www.youtube.com/watch?v=MZbTrniZ08A) is a little long, but it covers absolutely all the basics a Mac user needs to know to get up and running. File locations for the application itself, the configuration files, and the table data are documented on the [File Layout page](File-Layout#vpinballs-structure). That is unless you are running the 10.8.0 or very early 10.8.1 versions, where the configuration files were located in `~/.vpinball`.

## Updated the App

Updating the app on Mac is as simple as getting a new build from either the [Releases page](https://github.com/vpinball/vpinball/releases) or  an [Action build](https://github.com/vpinball/vpinball/actions) and dragging the downloaded file into the Applications folder. On Mac, dragging is overwriting: even though an app is a folder, the OS treats it like one file so you don't have to worry about stale files from an older build getting leftover and messing things up.

![Updating on macOS](img/mac/AppUpdate.jpg)

Note that your settings are stored in another location and are preserved across app updates.

## Tips, Tricks, and Troubleshooting

##### How do I hide the menu bar?

Upon initial installation, you'll probably see the macOS toolbar overtop of the main playfield display. Fix this by using `F12` to bring up the built-in LiveUI and then `Display Settings` -> `Playfield Display` -> `Display Mode: Borderless Fullscreen`. Then click the Disc icon at the top of the settings window to save the change.

![macOS Toolbar](img/mac/HideToolbar.jpg)

##### I can't open the virtual coin door to adjust volume or make other adjustments

For many ROM-based tables, you need to use the `End` keyboard key to open the virtual coin door if you want to do something like adjust the table's volume with the `7` and `8` keys. Mac keyboards don't have a dedicated `End` key so use the `Fn Right Arrow` sequence instead.