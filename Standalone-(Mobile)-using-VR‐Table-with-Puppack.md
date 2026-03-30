<!-- Note to self: Github markdown supports comments -->
<!-- Github docs support five callouts: > [!NOTE], [!TIP], [!IMPORTANT], [!WARNING], [!CAUTION] -->

>[!IMPORTANT]
>Changes on the Table only can be done using the [VPX-EDITOR](https://jsm174.github.io/vpx-editor/) for Standalone Versions !!

>[!WARNING]
>!You change the VPX-FILE itself, these Changes can't be done in the VBS-Script.

With latest Releases Rev.4837+ we got the Possibility to use Puppacks on (Displays) Backglass, ScoreView or Topper, if using a VR-Table on a Standalone (Mobile).
<img width="1919" height="1077" alt="Screenshot 2026-03-30 184636" src="https://github.com/user-attachments/assets/d09eab73-9fad-45ac-a320-801a6ef5bf08" />

Easyiest Way is, the Table already uses a Primitive "PinCab_Backglass", which uses a File named BackglassImage. If this is given, a Flasher (BackglassImage001) is injected, which uses as external Render Device the Backglass. If a Puppack is configured to play on BackglassScreen, it's displayed on the injected Flasher.
<img width="1314" height="774" alt="Screenshot 2026-03-30 184823" src="https://github.com/user-attachments/assets/c9432c9e-11b8-4719-bb1d-c915bd0a0a31" />
<img width="1319" height="774" alt="Screenshot 2026-03-30 184902" src="https://github.com/user-attachments/assets/65726d36-1c6a-465a-afe6-ab94bc035b66" />


If you use a Table the Backglass is named different, you might rename the Backglass to Backglassimage and assign it to the Primitive. 

If you want to use a Table with Backglass and FullDMD and want to display the Puppack on the FullDMD, you might have Luck and there is already a Flasher used for the FullDMD. 
<img width="1917" height="1037" alt="Screenshot 2026-03-29 080526" src="https://github.com/user-attachments/assets/2444e2b4-dad7-47a0-90b7-d338612c5615" />

Unselect all Layers and identify the "FullDMD"

<img width="502" height="415" alt="Screenshot 2026-03-29 080613" src="https://github.com/user-attachments/assets/02b7cea7-8d02-488b-a429-53525f2cab39" />
<img width="503" height="404" alt="Screenshot 2026-03-29 080634" src="https://github.com/user-attachments/assets/03fd3f3c-ca19-4e29-9252-b9ca983aa2eb" />
<img width="504" height="405" alt="Screenshot 2026-03-29 080653" src="https://github.com/user-attachments/assets/d9c4e9a2-bfde-4659-8e53-133caad82ed9" />
<img width="501" height="736" alt="Screenshot 2026-03-29 080715" src="https://github.com/user-attachments/assets/fe453fc9-14da-46ac-9dd9-2ccc269fef2b" />
 
You can simply change the Flasher to use an external Render Device and assign e.g. the ScoreView 
<img width="497" height="735" alt="Screenshot 2026-03-29 080735" src="https://github.com/user-attachments/assets/b6c60cbe-e7f5-4a4a-a7de-4455e982e487" />
<img width="502" height="741" alt="Screenshot 2026-03-29 080754" src="https://github.com/user-attachments/assets/42b21294-c916-4d4f-9f33-dd561d45fafa" />

When done save the VPX-File,
configure the Puppack  to play on FullDMD and upload it to your Device.

https://youtu.be/aaWiLx0dfws?is=n6bjuKi3vKLcq9gw
