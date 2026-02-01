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

2nd. Try was to replace the USB-Connection for the Button with a Bluetooth Connection.
So a Bluetooth Connection is established with the Pad and ready to go.
For this i took an ESP32S3 Microcontroller, already working in the ZeDMD.
Soldered some Parts together and programmed the Controller.
![image](https://github.com/user-attachments/assets/a43b182f-983b-494b-81ad-ea7d696adc33)

I'm new to this, so i searched for examples, how it could be done. 
I googled a lot, asked ChatGPT, how it can be done. The Code grew and got complex and more complex. With an ESP32 i wanted to use, i got the Error Message "insufficient Memory". So don't trust ChatGPT too much. You have your own Brain 😉.
A Connection with the Laptop broke together every few Seconds. But the Board with only a few Wires connected to the iPad has had a stable Connection. So i did a restart and used only the needed Code and not all that "we can add this and that and Option x, y, z ..."
At least i made in this way.

Here the INO i used to program the ESP32S3. Boards-Manager -> ESP 2.0.17

```
#include <BleKeyboard.h>

BleKeyboard bleKeyboard("BT ESP32 S3 PinDock");  // in Brackets the Name of the Device 

#define L_FLIP 14                                // Name assigned to the PIN  
#define R_FLIP 13                                // 
#define L_MAGN 12
#define R_MAGN 11
#define COIN 10
#define START 9                                 // while chatting with ChatGPT
#define ENTER 8                                 // i got the Hint not to use
#define QUIT 18                                 // PIN 3 and Pin 46


bool keyStates[8] = {false, false, false, false, false, false, false, false};
int keyPins[8] = {L_FLIP, R_FLIP, L_MAGN, R_MAGN, COIN, START, ENTER, QUIT};
uint8_t keyCodes[8] = {KEY_LEFT_SHIFT, KEY_RIGHT_SHIFT, KEY_LEFT_CTRL, KEY_RIGHT_CTRL, '5', '1', KEY_RETURN, 'q'};


void setup() {
  Serial.begin(115200);
  Serial.println("Code running...");
  setInputs();
  bleKeyboard.begin();
}

bool connectNotificationSent = false;

void loop() {
  int counter;
  if(bleKeyboard.isConnected()) {
    if (!connectNotificationSent) {
      Serial.println("Code connected...");
      connectNotificationSent = true;
    }
    for(counter = 0; counter < 8; counter ++){
      handleButton(counter);
    }
  }
}

void setInputs() {
    pinMode(L_FLIP, INPUT_PULLUP);
    pinMode(R_FLIP, INPUT_PULLUP);
    pinMode(L_MAGN, INPUT_PULLUP);
    pinMode(R_MAGN, INPUT_PULLUP);
    pinMode(COIN, INPUT_PULLUP);
    pinMode(START, INPUT_PULLUP);
    pinMode(QUIT, INPUT_PULLUP);
    pinMode(ENTER, INPUT_PULLUP);
    }

unsigned long debounceButtons[8];
int intervalDebounce = 50;

void handleButton(int keyIndex){
  // handle the button press
 if (millis()- debounceButtons[keyIndex]>=intervalDebounce){ 
  if (!digitalRead(keyPins[keyIndex])){
    // button pressed
    if (!keyStates[keyIndex]){
      debounceButtons[keyIndex]= millis();
      // key not currently pressed
      keyStates[keyIndex] = true;
      bleKeyboard.press(keyCodes[keyIndex]);
    }
  }
  else {
    // button not pressed
    if (keyStates[keyIndex]){
      debounceButtons[keyIndex]= millis();
      // key currently pressed
      keyStates[keyIndex] = false;
      bleKeyboard.release(keyCodes[keyIndex]);
    }
  }
}
}
```
Once running, connect the new Bluetooth Device with your mobile Device.
![image](https://github.com/user-attachments/assets/fc2f674a-e9d9-46ea-96c5-8e20cb7f8e61)

I know it's not perfekt, it's just a Prototype, let's call it "Proof of Concept".
For Example to connect this Dockingstation with my Samsung Galaxy S24+ i had to install an additional App. Also here i googled a lot. I found several placed where this App was mentioned. [nRF Connect](https://play.google.com/store/apps/details?id=no.nordicsemi.android.mcp&pcampaignid=web_share) 
It might be an unsupported Bluetooth-Protokoll or something like this, but it works.

Have fun 🤘
![image](https://github.com/user-attachments/assets/91837728-f370-4819-9fa1-dfac8e30b7f4)








