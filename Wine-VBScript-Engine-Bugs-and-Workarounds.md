# Bugs Requiring Workarounds

All of these bugs have some kind of workaround that permit a table to run properly.  They are roughly ordered by likelihood that you will run into them when trying to play a table.

### Compile fails when assigning multidimensional array by indices

[Wine Bug 53877](https://bugs.winehq.org/show_bug.cgi?id=53877) This is the most likely bug you'll run into by far and the workaround is somewhat involved.  There is a section dedicated to describing the fix here. TODO

### `If` boolean condition needs braces to work

[Wine Bug 55093](https://bugs.winehq.org/show_bug.cgi?id=55093) Code like this will cause an error.
```
If isGIOn <> Not IsOff Then
```
The workaround is to wrap the term following the boolean condition with braces
```
If isGIOn <> (Not IsOff) Then
```
### A single line `If` / `Else` without `Else` body fails to compile [(Bug 55006)](https://bugs.winehq.org/show_bug.cgi?id=55006)

The snippet below does not have any relevant code following `Else`.  This is valid VBScript but fails in Wine's implementation:
```
If x = 1 Then DoSomething() Else
```
You have your choice of workarounds.  Either follow the superfluous `Else` with a colon
```
If x = 1 Then DoSomething() Else:
```
or preferably, just delete the `Else` entirely.
```
If x = 1 Then DoSomething()
```
### Classes with lists of `Private` / `Public` / `Dim` declarations fails to compile

[Wine Bug 53644](https://bugs.winehq.org/show_bug.cgi?id=53644) TODO

### vbscript invoke_vbdisp not handling let property correctly for VT_DISPATCH arguments

[Wine Bug 53844](https://bugs.winehq.org/show_bug.cgi?id=53844) TODO

### `Sub` call arguments with complex arguments often require parenthesis to compile

[Wine Bug 54177](https://bugs.winehq.org/show_bug.cgi?id=54177) The title of this bug in the [WineHQ bug database](https://bugs.winehq.org/show_bug.cgi?id=54177) is actually "vbscript fails to compile sub call when argument expression contains multiplication" but the problem is more general than that.

Code like this will fail to compile
```
DMDScene.GetImage("Dig" & i).SetBounds (i - 20) * 16, 10, 16, 16
```
The workaround is to wrap the expression in parenthesis.
```
DMDScene.GetImage("Dig" & i).SetBounds ((i - 20) * 16), 10, 16, 16
```
This code also fails to compile
```
MatchReel1.SetValue(Match \ 10) + 1
```
and requires this fix:
```
MatchReel1.SetValue ((Match \ 10) + 1)
```
This code is yet another problem that fails to compile in VPX
```
DisplayB2SText (score(currentplayer)) &" " & "              BALL 1 "
```
and requires this fix:
```
DisplayB2SText ((score(currentplayer)) &" " & "              BALL 1 ")
```
So when in doubt, try adding some parenthesis around a complex function parameter and / or the entire function parameter list.  The character number in the VPX error message should give a good clue to what you need to do.

### VBScript gets stuck in endless `For` loop when `UBound(Empty)` and `On Error Resume Next`

[Wine Bug 54291](https://bugs.winehq.org/show_bug.cgi?id=54291) TODO

### A colon on a new line after `Then` fails to compile

[Wine Bug 55037](https://bugs.winehq.org/show_bug.cgi?id=55037) This code will successfully run under Windows
```
If Keycode = StartGameKey Then
  :pupevent 800
End If
```
The workaround is simple: just remove the colon.
```
If Keycode = StartGameKey Then
  pupevent 800
End If
```
### Coercion issue in `For` loop when right bound is a string

[Wine Bug 55052](https://bugs.winehq.org/show_bug.cgi?id=55052) This code loops 16 times on Windows but over 5,000,000 (!) times in Wine's implementation.
```
Dim i, num
num = "16"
For i = 0 To num
    WScript.Echo i
Next
```
There are several workarounds, but your best bet is to modify the `For` line to
```
For i = 0 To CInt(num)
```
### VBScript's round does not handle numdecimalplaces argument

[Wine Bug 55185](https://bugs.winehq.org/show_bug.cgi?id=55185) TODO

# Bugs Patched Up in VPX Itself

You shouldn't come across these issues as VPX has some hacks in place to work around them until Wine gets proper fixes in.  Please let the developers know if they still cause a problem.

### `GetRef` is Unimplemented
[Wine Bug 54221](https://bugs.winehq.org/show_bug.cgi?id=54221) `GetRef` is used by many table scripts to return a reference to a VBScript subroutine or function but it is completely unimplemented in Wine's Engine.  @jsm174 has ["probably the worst hack ever"](https://bugs.winehq.org/show_bug.cgi?id=54221#c10) in _standalone/inc/wine/dlls/vbscript/global.c_ in place to work around this until it is properly fixed upstream.  This simple example won't work without the hack in place.
```
Sub test
   Debug.print "test call"
End Sub

Dim funcAlias
set funcAlias = GetRef("test")

If Not IsObject(GetRef("test")) Then Debug.print "getref test not object"

funcAlias
```
### `Get_Item` Call on IDispatch Objects Is Not Supported
[Wine Bug 53889](https://bugs.winehq.org/show_bug.cgi?id=53889) Wine's VBScript engine does not handle an IDispatch object with a Get_Item method like so
```
PlayerScores(0).SetValue(1000)
```
@jsm174 has a workaround in VPX in _standalone/inc/wine/dlls/vbscript/interp.c_ for now that implements this capability.

### Failure to handle `ReDim` when variable is not yet created

[Wine Bug 53767](https://bugs.winehq.org/show_bug.cgi?id=53767) Pure Wine has a variety of failure issues around `ReDim` but @jsm174 has various workarounds in place.  Something like this
```
Const tnob = 5 ' total number of balls
ReDim rolling(tnob)
```
or this
```
Dim d
Redim d(10) 
```
do not work in Wine but should work in VPX with the fixes @jsm174 has in place in _standalone/inc/wine/dlls/vbscript/interp.c.