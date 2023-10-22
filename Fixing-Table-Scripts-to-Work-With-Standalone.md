Video Pinball tables uses [VBScript](https://learn.microsoft.com/en-us/previous-versions/t0aew7h6(v=vs.85)) as the scripting engine for its tables.  VPX Standalone leverages the VBScript engine from [Wine](https://github.com/wine-mirror/wine/tree/master/dlls/vbscript) as VBScript is not natively available for operating systems other than windows.  Wine's VBScript engine is not bug-free as you might expect, but bugs are opened against Wine as they are discovered and good progress is being made in knocking them down.  For those bugs that do remain open, there is usually a workaround available that gets a problem table working under Standalone.

What you'll find in practice is that script debugging can be a game of whack-a-mole: you'll fix one problem, run the table, and then the next problem pops up.  There are also two phases where problems are detected
- during compilation when the table is first run
- during execution when the table is being played

You might have to play a table for some time to ensure you've worked all the bugs out.

Wine vbscript error messages are generally not very helpful in telling you _what_ the real problem is but they are helpful in telling you _where_ the problem is.  Something like this is typical:
```
wine vbscript fails with: "Compile error: Line: 1817, Character: 2, Description unavailable"

TODO. Extracting and patching scripts.