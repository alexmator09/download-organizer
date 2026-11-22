# Download Organizer
 
A simple Bash script that sorts your Downloads folder into the right folders by file type. It shows a simulation first, and it only moves your files after you confirm.
 
Made to be easy to read: it only uses basic commands, so it is a good script to learn from.
 
## What it does
 
The script looks at the files in your Download folder and moves them like this:
 
| File type | Extensions | Destination |
|---|---|---|
| Pictures | jpg, jpeg, png, gif, webp, svg | `~/Pictures` |
| Documents | pdf, doc, docx, odt, txt, xls, xlsx, csv, ppt, pptx | `~/Documents` |
| Videos | mp4, mkv, avi, mov, webm | `~/Videos` |
| Music | mp3, wav, flac, ogg, m4a | `~/Music` |
| Zips | zip, tar, gz, 7z, rar | `~/Downloads/Zips` |
| Installers | deb, rpm, appimage, run | `~/Downloads/Installers` |
 
Files with other extensions are left where they are.
