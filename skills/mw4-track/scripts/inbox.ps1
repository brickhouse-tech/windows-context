$root = Join-Path ([Environment]::GetFolderPath('MyPictures')) 'MW4-Tracker'
New-Item -ItemType Directory -Force (Join-Path $root 'done') | Out-Null
$shots = Get-ChildItem -LiteralPath $root -File |
    Where-Object { $_.Extension -in '.png', '.jpg', '.jpeg', '.webp', '.bmp' } |
    Sort-Object LastWriteTime
if (-not $shots) { "Inbox empty: $root"; exit 0 }
$shots | ForEach-Object { $_.FullName }
