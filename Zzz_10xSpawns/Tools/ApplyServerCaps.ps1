param(
    [string]$ServerConfigPath = ""
)

$ErrorActionPreference = 'Stop'

function Resolve-ServerConfigPath {
    param([string]$PathParam)

    if ([string]::IsNullOrWhiteSpace($PathParam) -eq $false) {
        return (Resolve-Path -LiteralPath $PathParam).Path
    }

    $scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
    $gameRoot   = Resolve-Path (Join-Path $scriptRoot "..\..")
    $default    = Join-Path $gameRoot "serverconfig.xml"

    if (Test-Path -LiteralPath $default) { return $default }

    throw "Could not find serverconfig.xml. Pass -ServerConfigPath with the full path."
}

try {
    $configPath = Resolve-ServerConfigPath -PathParam $ServerConfigPath
    Write-Host "Applying caps to: $configPath" -ForegroundColor Cyan

    $content = Get-Content -LiteralPath $configPath -Raw

    # Target values
    $targets = @{
        'MaxSpawnedZombies'   = '400'
        'MaxSpawnedAnimals'   = '50'
        'BloodMoonEnemyCount' = '64'
        'PlayerSafeZoneLevel' = '0'
        'PlayerSafeZoneHours' = '0'
    }

    foreach ($key in $targets.Keys) {
        $val = [Regex]::Escape($targets[$key])
        $pattern = "(<property\s+name=\"$key\"\s+value=\")[^"]+(\")"
        $replacement = "${1}$($targets[$key])${2}"
        $newContent = [Regex]::Replace($content, $pattern, $replacement)
        if ($newContent -ne $content) {
            $content = $newContent
            Write-Host ("  - Set {0} = {1}" -f $key, $targets[$key]) -ForegroundColor Green
        } else {
            Write-Host ("  - WARNING: Could not find property '{0}' to set" -f $key) -ForegroundColor Yellow
        }
    }

    $backupPath = "$configPath.bak"
    Copy-Item -LiteralPath $configPath -Destination $backupPath -Force
    Set-Content -LiteralPath $configPath -Value $content -Encoding UTF8

    Write-Host "Done. Backup saved to: $backupPath" -ForegroundColor Cyan
    Write-Host "If access was denied, run this script as Administrator." -ForegroundColor Yellow
}
catch {
    Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}


