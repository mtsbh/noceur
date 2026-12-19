$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
Get-Process noceur-app -ErrorAction SilentlyContinue | Stop-Process
git checkout master
git pull origin master
npm --prefix ui ci
npm --prefix ui run build
cargo build --release -p noceur-app --features custom-protocol
Start-Process .\target\release\noceur-app.exe