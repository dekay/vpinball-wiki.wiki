## Here a little "How To" install the VPinLeaders ScoreServer on Win11

To use VPinLeaders some Requirements are needed:
* you need a special VPX-Standalone Version, that supports transmittig Scores from [VPinLeaders](https://www.vpinleaders.com/howto.html)
* you need a Python "virtualenv", for that open PowerShell

pip install virtualenv

virtualenv Score_Server

.\Score_Server\Scripts\activate

<img width="1113" height="626" alt="image" src="https://github.com/user-attachments/assets/5c231de8-72f9-4624-a8b8-cd82096d458e" />

git clone https://github.com/herrMirto/vpinleaders-client.git

edit the requirements.txt **only this should be in there**

`
PyQt6

requests

websocket-client

Pillow

screeninfo

pynput

numpy

opencv-python

dbus-next

mss

pyobjc; sys_platform == "darwin"
`




