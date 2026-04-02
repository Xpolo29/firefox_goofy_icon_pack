#!/bin/bash

cd /home/jb/code/magisk/icon_pack/
rm *.apk
apktool b MyIconPack
zipalign -v 4 MyIconPack/dist/MyIconPack.apk MyIconPack-aligned.apk
apksigner sign --ks my-key.jks --out MyIconPack-final.apk MyIconPack-aligned.apk
adb install MyIconPack-final.apk
