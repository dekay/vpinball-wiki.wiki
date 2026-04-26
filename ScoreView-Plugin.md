The ScoreView Plugin is used to display the DMD without the need to modify the Script.
Once these Default Settings are made, you can load the Table. If the Table is loaded, open the Options Menu by tapping the top right Edge.



select Display Settings
![image](https://github.com/user-attachments/assets/ad018098-1ef9-4d20-927c-a602bdc2c068)

select ScoreView Display
![image](https://github.com/user-attachments/assets/bd6f63c3-e022-4bff-9d35-8f7563229175)

enable ScoreView
![image](https://github.com/user-attachments/assets/768659c1-239e-4af3-bc06-2fc935cce65d)

if active, the ScoreView Display is free sizeable and movable on the Screen.
![image](https://github.com/user-attachments/assets/4be0dc90-3e9f-4153-a031-2b20083dcd38)

to get the best results, it's recommend to stay with the original Formfaktor.
Usual DMDs are 4:1 -> 128x32, or hires 256x64, 8:1 -> 128x16, or Sega 3:1 -> 192x64
Select one of these presets, resize the DMD you like it, move it to Position.
![image](https://github.com/user-attachments/assets/544a1821-6f8a-44d9-9d4a-b27d77393909)

save either for this Table only, or global as Default for all Tables.
![image](https://github.com/user-attachments/assets/846b62c8-0b91-4faa-a178-ad96746575c9)

The apperance of the DMD can be modifyed by putting a SCV File into the Tables Folder.
***The File has to be named same as the Table with SCV Extension***
The SCV File contains Information about how the DMD is rendered, such as DotSize or Glass-Characteristics infront of the DMD.

On an Android or iOS Device, you might download the Presets from [GitHub](https://github.com/vpinball/vpinball/tree/master/plugins/scoreview/layouts)
![image](https://github.com/user-attachments/assets/31f7e1bc-0160-4168-bc66-632c02fe8c04)

Here you see the possible Glass-Characteristics infront of your DMD.
If you do not want any of then, let the Space behind "Image:" empty.
```
#Default layout for 128x32 DMD

Width: 128
Height: 32
Fit: Contain

Visuals:
	- DMD:
		Rect: [0,0,128,32]
		Style: Neon Plasma
		Size: [128, 32]
		Glass:
			Roughness: 0.1
			Image:     
			Area:      [0,0,1024,256]
			Ambient:   [0.4,0.4,0.4]
```


You can't do it per Default, you have to add for each Table an SCV, if you want to get rid of the "dirty" or "scratched" Glass infront of the DMD.
A [Feature Request](https://github.com/vpinball/vpinball/issues/3112) is still open.
![image](https://github.com/user-attachments/assets/270f294f-6538-40b4-8192-93fdbe7f5446)

Which SCV you use for which DMD?
<img width="1640" height="1459" alt="IMG_2163" src="https://github.com/user-attachments/assets/36702eab-6ce1-4cfb-8b50-56342646af22" />



Also you can change the Color of the DMD. Here is the Part of the Scoreview Plugin which Colors are supported. You only need to exchange this explression in the SCV-File you use.
![IMG_1861](https://github.com/user-attachments/assets/5a009bdd-534e-4ddc-99cf-61c9610b7287)

These will look like this:

***RED LED***
![image](https://github.com/user-attachments/assets/0102246c-1ac8-4f1c-9df7-6b96238bd6f7)

***GREEN LED***
![image](https://github.com/user-attachments/assets/97653794-a4f7-46ee-8fe8-cbb7a73a2d23)

***YELLOW LED***
![image](https://github.com/user-attachments/assets/0f26dad8-0d35-4538-a7a7-e504d3cb2ee1)

***GENERIC LED***
![image](https://github.com/user-attachments/assets/04f4a99d-9e81-44f8-a594-fbf979b48edd)

***GENERIC PLASMA***
![image](https://github.com/user-attachments/assets/de650bce-a3a6-4a5e-8d65-e3577602ee98)

***Glass-Dirty-1***
![Glass-Dirty-1](https://github.com/user-attachments/assets/0e4bb585-4f6a-47c3-8381-b4c8de7eec21)

***Glass-Dirty-2***
![Glass-Dirty-2](https://github.com/user-attachments/assets/b8d0ccd7-e0ba-4d67-8c36-a1cf62bf26f6)


***Glass-Cracked-1***
![Glass-Cracked-1](https://github.com/user-attachments/assets/44f6e0f6-45f9-4de7-bf52-b022e625f5f0)


***Glass-Cracked-2***
![Glass-Cracked-2](https://github.com/user-attachments/assets/04c11b85-fd71-431b-953b-5040b3bd4cff)

Copy the SCV-File that fits the DMD-Resolution (128x16 or 128x32 or one of the alphas) next to the Table-File. ***Rename the SCV File to the Name the Table has.***
Make the Changes of your Favour.
![image](https://github.com/user-attachments/assets/7419e00d-8307-4ba2-920c-a0c7caead812)

If you are done, it should look like this.
![image](https://github.com/user-attachments/assets/4694cf09-0b85-4021-a421-9113d06e2e9c)












