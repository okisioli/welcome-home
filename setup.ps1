<#
.SYNOPSIS
Installs the command-line tools listed in .toolbelt for the current Windows user.

.DESCRIPTION
Uses the installer best suited to each configured tool. Dependencies such as
Python/pip or Node.js/npm are installed only when a configured tool needs them.
The script is safe to re-run: commands that are already available are skipped.

.EXAMPLE
.\setup.ps1
#>
[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$toolbeltPath = Join-Path $PSScriptRoot '.toolbelt'
$toolbeltBin = Join-Path $env:LOCALAPPDATA 'Toolbelt\bin'

function Add-UserPathEntry {
    param([Parameter(Mandatory)][string]$PathEntry)

    if (-not (Test-Path $PathEntry)) {
        New-Item -ItemType Directory -Path $PathEntry -Force | Out-Null
    }

    $currentPath = [Environment]::GetEnvironmentVariable('Path', 'User')
    $entries = @($currentPath -split ';' | Where-Object { $_ })
    if ($entries -notcontains $PathEntry) {
        [Environment]::SetEnvironmentVariable('Path', ($entries + $PathEntry -join ';'), 'User')
    }

    if (@($env:Path -split ';') -notcontains $PathEntry) {
        $env:Path = "$PathEntry;$env:Path"
    }
}

function Test-ToolAvailable {
    param([Parameter(Mandatory)][string]$Command)

    return $null -ne (Get-Command $Command -ErrorAction SilentlyContinue)
}

function Ensure-Winget {
    if (-not (Test-ToolAvailable 'winget')) {
        throw 'winget is required to bootstrap this toolbelt. Install "App Installer" from the Microsoft Store, then run this script again.'
    }
}

function Ensure-Python {
    if (-not (Test-ToolAvailable 'py')) {
        Ensure-Winget
        Write-Host 'Installing Python...'
        & winget install --id Python.Python.3.13 --exact --scope user --accept-package-agreements --accept-source-agreements --disable-interactivity
        if ($LASTEXITCODE -ne 0) { throw 'Python installation failed.' }
    }

    & py -m ensurepip --upgrade
    if ($LASTEXITCODE -ne 0) { throw 'pip setup failed.' }

    $pythonUserBase = (& py -m site --user-base).Trim()
    Add-UserPathEntry (Join-Path $pythonUserBase 'Scripts')
}

function Ensure-Node {
    if (-not (Test-ToolAvailable 'npm')) {
        Ensure-Winget
        Write-Host 'Installing Node.js...'
        & winget install --id OpenJS.NodeJS.LTS --exact --scope user --accept-package-agreements --accept-source-agreements --disable-interactivity
        if ($LASTEXITCODE -ne 0) { throw 'Node.js installation failed.' }
    }

    $npmPrefix = (& npm config get prefix).Trim()
    Add-UserPathEntry $npmPrefix
}

function Install-WingetTool {
    param([Parameter(Mandatory)][string]$PackageId)

    Ensure-Winget
    & winget install --id $PackageId --exact --scope user --accept-package-agreements --accept-source-agreements --disable-interactivity
    if ($LASTEXITCODE -ne 0) { throw "Installation failed for winget package '$PackageId'." }
}

function Install-PipTool {
    param([Parameter(Mandatory)][string]$PackageName)

    Ensure-Python
    & py -m pip install --user --upgrade $PackageName
    if ($LASTEXITCODE -ne 0) { throw "Installation failed for Python package '$PackageName'." }
}

function Install-NpmTool {
    param([Parameter(Mandatory)][string]$PackageName)

    Ensure-Node
    & npm install --global $PackageName
    if ($LASTEXITCODE -ne 0) { throw "Installation failed for npm package '$PackageName'." }
}

function New-CommandShim {
    param(
        [Parameter(Mandatory)][string]$Command,
        [Parameter(Mandatory)][string]$TargetCommand
    )

    Add-UserPathEntry $toolbeltBin
    $shimPath = Join-Path $toolbeltBin "$Command.cmd"
    "@echo off`r`n$TargetCommand %*" | Set-Content -Path $shimPath -Encoding Ascii
}

function Get-ConfiguredTools {
    if (-not (Test-Path $toolbeltPath)) {
        throw "Could not find .toolbelt at '$toolbeltPath'."
    }

    $tools = foreach ($line in Get-Content $toolbeltPath) {
        if ($line -match '^\s*$' -or $line -match '^\s*(command|[-]+)') { continue }
        $columns = $line -split '\s+', 3
        if ($columns.Count -lt 2) {
            throw "Invalid .toolbelt entry: '$line'"
        }

        [PSCustomObject]@{
            Command = $columns[0]
            Repository = $columns[1]
        }
    }

    return @($tools)
}

$installers = @{
    broot = @{ Type = 'winget'; Package = 'Canop.Broot' }
    lazygit = @{ Type = 'winget'; Package = 'JesseDuffield.Lazygit' }
    lazypg = @{ Type = 'pip'; Package = 'pgcli'; AliasFor = 'pgcli' }
    pgcli = @{ Type = 'pip'; Package = 'pgcli' }
    spf = @{ Type = 'winget'; Package = 'yorukot.superfile' }
    'yt-dlp' = @{ Type = 'winget'; Package = 'yt-dlp.yt-dlp' }
}

foreach ($tool in Get-ConfiguredTools) {
    if (Test-ToolAvailable $tool.Command) {
        Write-Host "$($tool.Command) is already available; skipping."
        continue
    }

    $installer = $installers[$tool.Command]
    if ($null -eq $installer) {
        Write-Warning "No installer is configured for '$($tool.Command)' ($($tool.Repository)). Add it to the installer map in setup.ps1."
        continue
    }

    Write-Host "Installing $($tool.Command)..."
    switch ($installer.Type) {
        'winget' { Install-WingetTool $installer.Package }
        'pip' { Install-PipTool $installer.Package }
        'npm' { Install-NpmTool $installer.Package }
        default { throw "Unsupported installer type '$($installer.Type)' for '$($tool.Command)'." }
    }

    if ($installer.ContainsKey('AliasFor')) {
        New-CommandShim -Command $tool.Command -TargetCommand $installer.AliasFor
    }

    if (-not (Test-ToolAvailable $tool.Command)) {
        Write-Warning "$($tool.Command) was installed but is not available in this PowerShell session. Open a new terminal and try again."
    }
}
