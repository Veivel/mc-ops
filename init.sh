#!/bin/bash

# download fabric server jar
# change version if necessary: https://fabricmc.net/use/server/
mkdir -p ./src
cd ./src
curl -OJ https://meta.fabricmc.net/v2/versions/loader/1.21.10/0.18.1/1.1.0/server/jar
mv fabric-server-mc*.jar server.jar

# set startup script (with aikar's flags)
# from: https://flags.sh/
cp ../start.sh ./
chmod +x ./start.sh

# create empty backups folder
mkdir -p ./backups

# agree to Minecraft EULA
touch ./eula.txt
echo eula=true > eula.txt

# deps
sudo apt install default-jre

# start
./start.sh