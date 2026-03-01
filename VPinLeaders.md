## Here a little "How To" install the VPinLeaders ScoreServer on Win11

To use VPinLeaders some Requirements are needed:
* you need a special VPX-Standalone Version, that supports transmittig Scores from [VPinLeaders](https://www.vpinleaders.com/howto.html)
* you need a Python "virtualenv", for that open PowerShell

**pip install virtualenv**

**virtualenv Score_Server**

**.\vpin_score\Scripts\activate**

<img width="1113" height="626" alt="image" src="https://github.com/user-attachments/assets/5c231de8-72f9-4624-a8b8-cd82096d458e" />

**git clone https://github.com/herrMirto/vpinleaders-client.git**

**edit the requirements.txt** **only this should be in there**

<img width="715" height="323" alt="image" src="https://github.com/user-attachments/assets/6daee21e-1428-4c65-beb7-72bb889b13d8" />

**pip install -r requirements.txt**

Create your own Account and copy the VPinLeaders Config File into the just installed VPinLeaders_Client

<img width="473" height="851" alt="image" src="https://github.com/user-attachments/assets/93a00acd-502f-4f1d-a24e-6b75ab1c009e" />

It should look like this 

<img width="269" height="426" alt="image" src="https://github.com/user-attachments/assets/42f81ca8-e51f-400c-9391-5f2f270a0194" />

once you are done, you can start the Score_Server ** python main.py**

<img width="1117" height="357" alt="image" src="https://github.com/user-attachments/assets/6d0d3b32-b633-4a19-b59a-46e7bcddc6eb" />







