#!/bin/sh
mkdir /tmp/zapret
cd /tmp/zapret
curl -kL --output /tmp/zapret/zapret.zip https://github.com/remittor/zapret-openwrt/releases/download/v72.20260307/zapret_v72.20260307_aarch64_cortex-a53.zip
# add extractor
apk update
apk add unzip
unzip /tmp/zapret/zapret.zip
# install packs
cd /tmp/zapret/apk
apk add --allow-untrusted /tmp/zapret/apk/zapret-72.20260307-r1.apk
apk add --allow-untrusted /tmp/zapret/apk/luci-app-zapret-72.20260307-r1.apk
# remove apks
#rm -r /tmp/zapret/
