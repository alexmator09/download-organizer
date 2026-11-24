#!/bin/bash

# Ignore uppercase/lowercase
shopt -s nocaseglob

# Folders 
documents=~/Documents
pictures=~/Pictures
videos=~/Videos
music=~/Music
zips=~/Downloads/Zips
installers=~/Downloads/Installers

# Go to Downloads
cd ~/Downloads || exit

# ---- DRY-RUN ----
echo "--- DRY-RUN (nothing is moved yet) ---"

echo "--> Pictures:"
ls *.jpg *.jpeg *.png *.gif *.webp *.svg 2>/dev/null

echo "--> Documents:"
ls *.pdf *.doc *.docx *.odt *.txt *.xls *.xlsx *.csv *.ppt *.pptx 2>/dev/null

echo "--> Videos:"
ls *.mp4 *.mkv *.avi *.mov *.webm 2>/dev/null

echo "--> Music:"
ls *.mp3 *.wav *.flac *.ogg *.m4a 2>/dev/null

echo "--> Zips:"
ls *.zip *.tar *.gz *.7z *.rar 2>/dev/null

echo "--> Installers:"
ls *.deb *.rpm *.appimage *.run *.exe 2>/dev/null

echo ""
echo "Do you want to move the files now? (y/n)"
read answer

# ---- Move ----
if [ "$answer" = "y" ]; then
    mkdir -p "$documents" "$pictures" "$videos" "$music" "$zips" "$installers"

    mv -n *.jpg *.jpeg *.png *.gif *.webp *.svg "$pictures" 2>/dev/null
    mv -n *.pdf *.doc *.docx *.odt *.txt *.xls *.xlsx *.csv *.ppt *.pptx "$documents" 2>/dev/null
    mv -n *.mp4 *.mkv *.avi *.mov *.webm "$videos" 2>/dev/null
    mv -n *.mp3 *.wav *.flac *.ogg *.m4a "$music" 2>/dev/null
    mv -n *.zip *.tar *.gz *.7z *.rar "$zips" 2>/dev/null
    mv -n *.deb *.rpm *.appimage *.run *.exe "$installers" 2>/dev/null

    echo "Done!"
else
    echo "Cancelled. Nothing was moved."
fi
