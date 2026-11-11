[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'

function Get-ComposeArguments {
    param([string]$ComposeName)

    $arguments = @('compose', '-f', $ComposeName)
    foreach ($envFile in @('.env', '.env.local')) {
        if (Test-Path -LiteralPath $envFile -PathType Leaf) {
            $arguments += @('--env-file', $envFile)
        }
    }
    return $arguments
}

function Initialize-ServiceEnvironment {
    param([string]$ComposeName)

    if (-not (Test-Path -LiteralPath 'setup.json' -PathType Leaf)) {
        return
    }
    $settings = Get-Content -Raw -LiteralPath 'setup.json' | ConvertFrom-Json
    $composeArgs = Get-ComposeArguments -ComposeName $ComposeName
    # Let Compose resolve existing dotenv values without evaluating required expressions yet.
    $environmentLines = & docker @composeArgs config --environment --no-interpolate --no-normalize --no-consistency
    if ($LASTEXITCODE -ne 0) {
        throw 'Docker Compose could not read the existing environment settings.'
    }
    $environmentValues = @{}
    foreach ($line in $environmentLines) {
        if ($line -match '^([^=]+)=(.*)$') {
            $environmentValues[$Matches[1]] = $Matches[2]
        }
    }

    foreach ($setting in $settings) {
        if (-not [string]::IsNullOrWhiteSpace($environmentValues[$setting.name])) {
            continue
        }
        # An exported empty value would override even a newly saved local value.
        if ($null -ne [Environment]::GetEnvironmentVariable($setting.name)) {
            throw "Remove the empty shell environment variable $($setting.name), then retry."
        }
        while ($true) {
            $prompt = "$($setting.name): $($setting.prompt)"
            if ($setting.secret) {
                $secureValue = Read-Host $prompt -AsSecureString
                $pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secureValue)
                try {
                    $value = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer)
                }
                finally {
                    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer)
                    $secureValue.Dispose()
                }
            }
            else {
                $value = (Read-Host $prompt).Trim()
                if ($value -eq '' -and $setting.default) {
                    $value = $setting.default
                }
            }
            if (-not [string]::IsNullOrWhiteSpace($value) -and
                $value -notmatch '[\r\n]' -and
                (-not $setting.pattern -or $value -cmatch $setting.pattern)) {
                break
            }
            Write-Warning "Enter a nonempty, single-line value. $($setting.prompt)"
        }

        # Single quotes keep dollar signs literal in Compose dotenv files.
        $entry = $setting.name + "='" + $value.Replace("'", "\'") + "'"
        $localPath = Join-Path (Get-Location).Path '.env.local'
        $localLines = @()
        if (Test-Path -LiteralPath $localPath -PathType Leaf) {
            $localLines = @(Get-Content -LiteralPath $localPath)
        }
        $assignment = '^\s*(?:export\s+)?' + [regex]::Escape($setting.name) + '\s*[=:]'
        $localLines = @($localLines | Where-Object { $_ -notmatch $assignment }) + $entry
        [IO.File]::WriteAllLines($localPath, [string[]]$localLines, [Text.UTF8Encoding]::new($false))
        $value = $null
        $entry = $null
    }
}

function Start-ComposeProject {
    param([System.IO.FileInfo]$ComposeFile)

    if (-not (Get-Command docker -CommandType Application -ErrorAction SilentlyContinue)) {
        throw 'Install Docker Desktop with Docker Compose before starting services.'
    }

    $originalPortValues = @{}
    Push-Location -LiteralPath $ComposeFile.DirectoryName
    try {
        Initialize-ServiceEnvironment -ComposeName $ComposeFile.Name
        $composeArgs = Get-ComposeArguments -ComposeName $ComposeFile.Name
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
