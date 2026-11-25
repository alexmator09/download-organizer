# Folders
$downloads  = "$HOME\Downloads"
$documents  = "$HOME\Documents"
$pictures   = "$HOME\Pictures"
$videos     = "$HOME\Videos"
$music      = "$HOME\Music"
$zips       = "$HOME\Downloads\Zips"
$installers = "$HOME\Downloads\Installers"

# Go to Downloads
Set-Location $downloads -ErrorAction Stop

# ---- DRY-RUN ----
Write-Host "--- DRY-RUN (nothing is moved yet) ---"

Write-Host "Pictures:"
(Get-ChildItem *.jpg, *.jpeg, *.png, *.gif, *.webp, *.svg -File).Name

Write-Host "Documents:"
(Get-ChildItem *.pdf, *.doc, *.docx, *.odt, *.txt, *.xls, *.xlsx, *.csv, *.ppt, *.pptx -File).Name

Write-Host "Videos:"
(Get-ChildItem *.mp4, *.mkv, *.avi, *.mov, *.webm -File).Name

Write-Host "Music:"
(Get-ChildItem *.mp3, *.wav, *.flac, *.ogg, *.m4a -File).Name

Write-Host "Zips:"
(Get-ChildItem *.zip, *.tar, *.gz, *.7z, *.rar -File).Name

Write-Host "Installers:"
(Get-ChildItem *.exe, *.msi -File).Name

Write-Host ""
Write-Host "Do you want to move the files now? (y/n)"
$answer = Read-Host

# ---- Move ----
if ($answer -eq "y") {
    New-Item -ItemType Directory -Force -Path $documents, $pictures, $videos, $music, $zips, $installers | Out-Null

    # Without -Force, Move-Item never overwrites a file that already exists
    Get-ChildItem *.jpg, *.jpeg, *.png, *.gif, *.webp, *.svg -File | Move-Item -Destination $pictures -ErrorAction SilentlyContinue
    Get-ChildItem *.pdf, *.doc, *.docx, *.odt, *.txt, *.xls, *.xlsx, *.csv, *.ppt, *.pptx -File | Move-Item -Destination $documents -ErrorAction SilentlyContinue
    Get-ChildItem *.mp4, *.mkv, *.avi, *.mov, *.webm -File | Move-Item -Destination $videos -ErrorAction SilentlyContinue
    Get-ChildItem *.mp3, *.wav, *.flac, *.ogg, *.m4a -File | Move-Item -Destination $music -ErrorAction SilentlyContinue
    Get-ChildItem *.zip, *.tar, *.gz, *.7z, *.rar -File | Move-Item -Destination $zips -ErrorAction SilentlyContinue
    Get-ChildItem *.exe, *.msi -File | Move-Item -Destination $installers -ErrorAction SilentlyContinue

    Write-Host "Done!"
}
else {
    Write-Host "Cancelled. Nothing was moved"
}