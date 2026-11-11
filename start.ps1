[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

function Start-ComposeProject {
    param([System.IO.FileInfo]$ComposeFile)

    if (-not (Get-Command docker -CommandType Application -ErrorAction SilentlyContinue)) {
        throw 'Install Docker Desktop with Docker Compose before starting services.'
    }

    $originalPortValues = @{}
    Push-Location -LiteralPath $ComposeFile.DirectoryName
    try {
        $composeArgs = @('compose', '-f', $ComposeFile.Name)
        $json = & docker @composeArgs config --format json
        if ($LASTEXITCODE -ne 0) {
            throw 'Docker Compose could not read the configuration.'
        }
        $config = ConvertFrom-Json -InputObject ($json -join "`n")

        foreach ($setting in $config.'x-setup-ports'.PSObject.Properties) {
            while ($true) {
                $choice = (Read-Host "Host port for $($setting.Name) [$($setting.Value)]").Trim()
                if ($choice -eq '') {
                    break
                }
                $port = 0
                if ([int]::TryParse($choice, [ref]$port) -and $port -ge 1 -and $port -le 65535) {
                    $originalPortValues[$setting.Name] = [Environment]::GetEnvironmentVariable($setting.Name)
                    [Environment]::SetEnvironmentVariable($setting.Name, [string]$port)
                    break
                }
                Write-Warning 'Enter a port from 1 to 65535, or press Enter to keep the default.'
            }
        }

        & docker @composeArgs up -d
        if ($LASTEXITCODE -ne 0) {
            throw 'Docker Compose could not start the project.'
        }

        Write-Host "Published ports for $($ComposeFile.Directory.Name):"
        & docker @composeArgs ps --orphans=false
        if ($LASTEXITCODE -ne 0) {
            throw 'Docker Compose could not report the published ports.'
        }
    }
    finally {
        foreach ($name in $originalPortValues.Keys) {
            [Environment]::SetEnvironmentVariable($name, $originalPortValues[$name])
        }
        Pop-Location
    }
}

$composeNames = 'compose.yaml', 'compose.yml', 'docker-compose.yaml', 'docker-compose.yml'
$servicesPath = Join-Path $PSScriptRoot 'services'
$setupFailed = $false

foreach ($directory in (Get-ChildItem -LiteralPath $servicesPath -Directory | Sort-Object Name)) {
    $composeFile = $null
    foreach ($name in $composeNames) {
        $candidate = Join-Path $directory.FullName $name
        if (Test-Path -LiteralPath $candidate -PathType Leaf) {
            $composeFile = Get-Item -LiteralPath $candidate
            break
        }
    }
    if (-not $composeFile -or (Read-Host "Install and start $($directory.Name)? [y/N]") -notmatch '^(y|yes)$') {
        continue
    }

    try {
        Start-ComposeProject -ComposeFile $composeFile
    }
    catch {
        Write-Warning "Setup for $($directory.Name) failed. $($_.Exception.Message)"
        $setupFailed = $true
    }
}

if ((Read-Host 'Install command-line tools? [y/N]') -match '^(y|yes)$') {
    & (Join-Path $PSScriptRoot 'install-cli-tools.ps1')
}

if ($setupFailed) {
    exit 1
}
