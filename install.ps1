# One-click install of the AI video editing skills (Windows).
#   irm https://raw.githubusercontent.com/push-on/ai-video-editing-skills/main/install.ps1 | iex
$ErrorActionPreference = "Stop"
$repo = "push-on/ai-video-editing-skills"
$branch = "main"
$base = if ($env:SKILLS_HOME) { $env:SKILLS_HOME } else { $HOME }
$tmp = Join-Path $env:TEMP ("ai-video-editing-skills-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $tmp | Out-Null
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Write-Host "Downloading the skills..."
    Invoke-WebRequest "https://github.com/$repo/archive/refs/heads/$branch.zip" -OutFile (Join-Path $tmp "skills.zip") -UseBasicParsing
    Expand-Archive -Path (Join-Path $tmp "skills.zip") -DestinationPath $tmp
    $src = Join-Path $tmp "ai-video-editing-skills-$branch\skills"
    $stamp = Get-Date -Format "yyyyMMdd-HHmmss"
    $targets = @(Join-Path $base ".claude\skills")
    if (Test-Path (Join-Path $base ".codex")) { $targets += Join-Path $base ".codex\skills" }
    if (Test-Path (Join-Path $base ".gemini")) { $targets += Join-Path $base ".gemini\skills" }
    foreach ($dest in $targets) {
        $backups = Join-Path (Split-Path $dest -Parent) "skill-backups"
        New-Item -ItemType Directory -Force -Path $dest | Out-Null
        foreach ($s in Get-ChildItem $src -Directory) {
            $target = Join-Path $dest $s.Name
            if (Test-Path $target) {
                New-Item -ItemType Directory -Force -Path $backups | Out-Null
                Move-Item $target (Join-Path $backups "$($s.Name)-$stamp")
                Write-Host "  older $($s.Name) moved to $backups\$($s.Name)-$stamp"
            }
            Copy-Item $s.FullName $target -Recurse
            Write-Host "  installed $($s.Name) -> $target"
        }
    }
    # Fonts: per-user install, no admin. Skips fonts that are already installed.
    $fontSrc = Join-Path $tmp "ai-video-editing-skills-$branch\fonts"
    if (Test-Path $fontSrc) {
        $testOnly = [bool]$env:FONTS_HOME
        $userFonts = if ($testOnly) { $env:FONTS_HOME } else { Join-Path $env:LOCALAPPDATA "Microsoft\Windows\Fonts" }
        $sysFonts = Join-Path $env:WINDIR "Fonts"
        $reg = "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts"
        New-Item -ItemType Directory -Force -Path $userFonts | Out-Null
        if (-not $testOnly -and -not (Test-Path $reg)) { New-Item -Path $reg -Force | Out-Null }
        $added = 0; $skipped = 0
        foreach ($font in Get-ChildItem $fontSrc -Recurse -File -Include *.ttf, *.otf) {
            $target = Join-Path $userFonts $font.Name
            if ((Test-Path $target) -or (Test-Path (Join-Path $sysFonts $font.Name))) { $skipped++; continue }
            Copy-Item $font.FullName $target
            if (-not $testOnly) {
                $kind = if ($font.Extension -eq ".otf") { "OpenType" } else { "TrueType" }
                New-ItemProperty -Path $reg -Name "$($font.BaseName) ($kind)" -Value $target -PropertyType String -Force | Out-Null
            }
            $added++
        }
        Write-Host "  fonts: $added installed, $skipped already there"
    }
    Write-Host "Done. Restart Claude so it loads the skills and fonts."
}
finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}