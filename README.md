# Download Organizer
 
A simple script that sorts your Downloads folder into the right folders by file type. It comes in two versions: Bash for Linux and PowerShell for Windows. It shows a dry-run first, and it only moves your files after you confirm.
 
Made to be easy to read: it only uses basic commands, so it is a good script to learn from.
 
## What it does
 
The script looks at the files in your Downloads folder and moves them like this:
 
| File type | Extensions | Destination |
|---|---|---|
| Pictures | jpg, jpeg, png, gif, webp, svg | `~/Pictures` |
| Documents | pdf, doc, docx, odt, txt, xls, xlsx, csv, ppt, pptx | `~/Documents` |
| Videos | mp4, mkv, avi, mov, webm | `~/Videos` |
| Music | mp3, wav, flac, ogg, m4a | `~/Music` |
| Zips | zip, tar, gz, 7z, rar | `~/Downloads/Zips` |
| Installers | deb, rpm, appimage, run (Linux) / exe, msi (Windows) | `~/Downloads/Installers` |
 
Files with other extensions are left where they are.

## How to use it on Linux
 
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

## How to use it on Windows

The PowerShell version is `download-organizer.ps1`. It does the same thing as the Bash script: dry-run first, then it asks before moving anything.

1. Download the script (you need [Git for Windows](https://git-scm.com/download/win)), or use **Code > Download ZIP** on GitHub:
```powershell
git clone https://github.com/alexmator09/download-organizer.git
cd download-organizer
```

2. Run it from PowerShell:
```powershell
powershell -ExecutionPolicy Bypass -File .\download-organizer.ps1
```

Windows blocks PowerShell scripts by default. The `-ExecutionPolicy Bypass` option allows this one script to run, and it does not change any setting of your system.

The script uses the folders of your user profile (`C:\Users\your-name\Downloads`, `Documents`, `Pictures`, `Videos` and `Music`). The `Zips` and `Installers` folders are created inside Downloads, like on Linux. If your Documents or Pictures folders are synced with OneDrive, change their path at the top of the script.
 
## Safety
 
- It shows a dry-run before moving anything.
- It never overwrites a file that already exists in the destination.
- It ignores folders and files with unknown extensions.
- It only looks at the files directly inside Downloads, not inside subfolders.

## Add more file types
 
Each type appears twice in the script: once in the dry-run (`ls` in Bash, `Get-ChildItem` in PowerShell) and once when moving (`mv` in Bash, `Move-Item` in PowerShell). If you add an extension, for example `*.bmp`, add it in **both** places.

## Requirements
 
- Linux: Bash (nothing else, it only uses standard commands: `cd`, `ls`, `mkdir` and `mv`).
- Windows: Windows 10 or 11 with PowerShell (already included).

## Contributing
 
Contributions are welcome. Please keep the code simple and easy to read.

## Credits

I wrote this script as a learning project, with help from Claude to design the code and write the first version.

## License
 
This project is licensed under the MPL 2 Mozilla Public License 2.0. See the [LICENSE](LICENSE) file for details.
