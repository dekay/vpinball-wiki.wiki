With latest Releases Rev.4837+ we got the Possibility to use Puppacks on (Displays) Backglass, ScoreView or Topper, if using a VR-Table on a Standalone (Mobile).
Easyiest Way is, the Table already uses a Primitive "PinCab_Backglass", which uses a File named BackglassImage. If this is given, a Flasher is injected, which uses as external RenderDevice the Backglass. If a Puppack is configured to play on BackglassScreen, it's displayed on the injected Flasher.
[Screenshot]

If you use a Table the Backglass is named different, you might rename the Backglass to Backglassimage and assign it to the Primitive. 
[Screenshot]

If you want to use a Table with Backglass and FullDMD and want to display the Puppack on the FullDMD, you might have Luck and there is already a Flasher used for the FullDMD. 
<img width="1917" height="1037" alt="Screenshot 2026-03-29 080526" src="https://github.com/user-attachments/assets/2444e2b4-dad7-47a0-90b7-d338612c5615" />

You can simply change the Flasher to use an external Render Device and assign e.g. the ScoreView 