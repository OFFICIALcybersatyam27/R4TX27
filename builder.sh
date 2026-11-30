#!/usr/bin/env sh

smaliFile="smali/com/OFFICIAL_cyber_satyam27/R4TX27/IOSocket.smali"

if [ -d $PREFIX/share/R4TX27 -a -d $HOME/R4TX27 ]; then
    echo "[!] You installed R4TX27 by both TermuxBlack and Github so please remove anyone first"
    exit 1
elif [ -d $PREFIX/share/R4TX27 ]; then
    appPath="$PREFIX/share/R4TX27/server/app/factory/decompiled"
else
    appPath="$HOME/R4TX27/server/app/factory/decompiled"
fi

read -p "[*] IP/URL/HOST : " host        
read -p "[*] PORT : " port

sed -i "s#http.*#http://$host:$port?model=\"#" $appPath/$smaliFile

apkmod -R "$appPath" -o ~/R4TX27/R4TX27.apk
