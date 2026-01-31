While playing on a Mobile Device, i asked me how can it be more comfortable?

Here an Idea, what can be done ...

I had some Buttons and a [programmable Keyboardcontroller](https://www.codemercs.com/de/starterkits/kw28eval) laying around.
![image](https://github.com/user-attachments/assets/8c0f27a8-a868-4e4b-927d-e2d85d62872f)
1st. Try was to program the Keyboardcontroller with the needed Keys and connect the Buttons to the Controller. This "Keyboard" was connected using an USB-Port.

A Display for the Scores would be great too, the LiLyGo ZeDMD is a bit tiny.
![image](https://github.com/user-attachments/assets/da774a94-ae9d-43f9-a9d1-2cdb2f75e9ea)
A bigger would be better, so i decided to use a 128x64 Display, where 128x32 (4:1) is used for the Scores. What you need for that, can be found [here](https://github.com/PPUC/ZeDMD).
![image](https://github.com/user-attachments/assets/a054c8c3-7420-455c-9947-1d6c9d15a51d)
All Things pluged together it looks like this.
![image](https://github.com/user-attachments/assets/6be276b2-6eef-42d8-bc1d-fc9b42342aac)

2nd. Try was to repace the USB-Connection for the Button with a Bluetooth Connection.
So a Bluetooth Connection is established with the Pad and ready to go.
For this i took an ESP32S3 Microcontroller, already working in the ZeDMD.
Soldered some Parts together and programmed the Controller.
![image](https://github.com/user-attachments/assets/a43b182f-983b-494b-81ad-ea7d696adc33)






