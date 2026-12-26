#!/bin/sh
set -eu

URL='https://raw.githubusercontent.com/ahmeds200917/AiTranslator/refs/heads/main/aitranslator_all.ipk'
DIR="$(mktemp -d /tmp/aitranslator.XXXXXX)"
IPK="$DIR/aitranslator_all.ipk"
trap 'rm -f "$IPK"; rmdir "$DIR"' 0

echo 'Downloading AITranslator...'
if command -v wget >/dev/null 2>&1; then
    wget -O "$IPK" "$URL"
elif command -v curl >/dev/null 2>&1; then
    curl -fL -o "$IPK" "$URL"
else
    echo 'Error: wget or curl is required.' >&2
    exit 1
fi

test -s "$IPK"
echo 'Installing AITranslator (force reinstall)...'
opkg --force-reinstall install "$IPK"
echo 'Installation successful.'
printf '\n%s\n%s\n%s\n%s\n%s\n\n' \
'**************************************************' \
'**                                              **' \
'**         Created by Eng:Ahmed Shawky          **' \
'**                                              **' \
'**************************************************'
echo 'Restarting Enigma2 GUI...'

sync
init 4
sleep 3
init 3
