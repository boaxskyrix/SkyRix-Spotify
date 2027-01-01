& {
    $ErrorActionPreference = 'Stop'
    Write-Host '   S K Y R I X   /   SPICETIFY   ' -BackgroundColor Black -ForegroundColor White
    Write-Host '   Windows installer by SkyRix X Corp   ' -BackgroundColor Black -ForegroundColor Gray
    $source = 'https://raw.githubusercontent.com/spicetify/cli/main/install.ps1'
    if (!(Test-Path "$env:APPDATA\Spotify\Spotify.exe")) {
        Write-Warning 'Spotify was not found at the usual desktop location. Check your installation before continuing.'
    }
    Write-Host "Upstream installer: $source"
    if ((Read-Host 'Download and run the Spicetify installer? [y/N]') -ne 'y') { return }
    $file = Join-Path ([IO.Path]::GetTempPath()) ("spicetify-" + [guid]::NewGuid() + ".ps1")
    try {
        Write-Progress -Activity 'SkyRix' -Status 'Downloading Spicetify' -PercentComplete 25
        Invoke-WebRequest -UseBasicParsing -Uri $source -OutFile $file
        Write-Progress -Activity 'SkyRix' -Completed
        & $file
        $cli = Get-Command spicetify.exe -ErrorAction SilentlyContinue
        if (!$cli) { throw 'Could not verify installation. Reopen PowerShell and run spicetify -v.' }
        & $cli.Source -v
        if ($LASTEXITCODE -ne 0) { throw 'Spicetify version check failed.' }
        Write-Host 'SkyRix | Spicetify CLI verified.' -ForegroundColor White -BackgroundColor Black
    } finally {
        Write-Progress -Activity 'SkyRix' -Completed
        Remove-Item -LiteralPath $file -Force -ErrorAction SilentlyContinue
    }
}