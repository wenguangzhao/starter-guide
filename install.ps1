# uchiawase-first スキルを Claude Code にインストールするスクリプト (Windows)
# 使い方: irm https://raw.githubusercontent.com/wenguangzhao/starter-guide/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'

$dest = Join-Path $HOME ".claude\skills\uchiawase-first"
$tmp  = Join-Path $env:TEMP ("starter-guide-install-" + [guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Force $tmp | Out-Null

try {
    $zip = Join-Path $tmp "repo.zip"
    Invoke-WebRequest "https://github.com/wenguangzhao/starter-guide/archive/refs/heads/main.zip" -OutFile $zip
    Expand-Archive $zip -DestinationPath $tmp
    $src = Get-ChildItem $tmp -Directory | Where-Object Name -like "starter-guide-*" | Select-Object -First 1
    New-Item -ItemType Directory -Force $dest | Out-Null
    Copy-Item (Join-Path $src.FullName "skills\uchiawase-first\*") $dest -Recurse -Force
    Write-Host "[OK] uchiawase-first スキルをインストールしました: $dest"
    Write-Host "Claude Code を再起動すると有効になります。"
}
finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
