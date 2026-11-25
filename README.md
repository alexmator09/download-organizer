# Download Organizer
 
A simple Bash script that sorts your Downloads folder into the right folders by file type. It shows a dry-run first, and it only moves your files after you confirm.
 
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
| Installers | deb, rpm, appimage, run, exe | `~/Downloads/Installers` |
 
Files with other extensions are left where they are.

## How to use it
 
1. Download the script:
```bash
git clone https://github.com/alexmator09/download-organizer.git
cd download-organizer
```
 
2. Make it executable:
```bash
chmod +x download-organizer.sh
```
 
3. Run it:
```bash
./download-organizer.sh
```
 
The script first prints a **dry-run** that lists the files it would move. Nothing is moved yet. Then it asks:
 
```
Do you want to move the files now? (y/n)
```
 
Type `y` to move the files, or anything else to cancel.
 
## Safety
 
- It shows a dry-run before moving anything.
- It never overwrites a file that already exists in the destination.
- It ignores folders and files with unknown extensions.
- It only looks at the files directly inside Downloads, not inside subfolders.

## Add more file types
 
Each type appears twice in the script: once in the dry-run (`ls`) and once when moving (`mv`). If you add an extension, for example `*.bmp`, add it in **both** places.

## Requirements
 
- Linux (or any system with Bash)
- Nothing else. It only uses standard commands: `cd`, `ls`, `mkdir` and `mv`.

## Contributing
 
Contributions are welcome. Please keep the code simple and easy to read.

## Credits

I wrote this script as a learning project, with help from Claude to design the code and write the first version.

## License
 
This project is licensed under the MPL 2 Mozilla Public License 2.0. See the [LICENSE](LICENSE) file for details.
