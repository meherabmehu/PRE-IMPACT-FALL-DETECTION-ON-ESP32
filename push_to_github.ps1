$ErrorActionPreference = 'Stop'
$repo = 'https://github.com/meherabmehu/PRE-IMPACT-FALL-DETECTION-ON-ESP32.git'
$existing = git remote get-url origin 2>$null
if (-not $existing) { git remote add origin $repo } else { git remote set-url origin $repo }
git branch -M main
git push -u origin main
