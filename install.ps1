$proj = "$HOME\powershell"

# Clean slate (optional — only if you want a fresh clone)
if (Test-Path $proj) { Remove-Item $proj -Recurse -Force }

git clone https://github.com/zhexhem/powershell $proj
Set-Location $proj

# Confirm we're about to run the file we just cloned
Test-Path .\setup.ps1
(Get-Item .\setup.ps1).FullName

powershell -NoProfile -ExecutionPolicy Bypass -File .\setup.ps1 -Force