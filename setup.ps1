param([ValidateSet('Check','Session','Install','Remove')][string]$Action='Check')
$ErrorActionPreference='Stop'
$bin=Join-Path $PSScriptRoot 'bin'
$exe=Join-Path $bin 'lorx.exe'
if ($bin.Contains(';')) { throw 'Choose a directory without semicolons.' }
function Update-LorXUserPath([bool]$add) {
    $key=[Microsoft.Win32.Registry]::CurrentUser.OpenSubKey('Environment',$true)
    try {
        $old=$key.GetValue('Path','',[Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames)
        $entries=@($old.Split(';') | Where-Object { $_ -ne $bin })
        if ($add) { $entries=@($bin)+$entries }
        elseif ($old.Split(';') -notcontains $bin) { return }
        $kind=if ($key.GetValueNames() -contains 'Path') { $key.GetValueKind('Path') } else { [Microsoft.Win32.RegistryValueKind]::ExpandString }
        $key.SetValue('Path',($entries -join ';'),$kind)
    } finally { $key.Dispose() }
}
if ($Action -eq 'Remove') {
    Update-LorXUserPath $false
    $env:Path=($env:Path.Split(';') | Where-Object { $_ -ne $bin }) -join ';'
    return
}
foreach ($line in Get-Content -LiteralPath "$PSScriptRoot\SHA256SUMS.txt") {
    if ($line -notmatch '^([A-F0-9]{64})  (.+)$') { throw 'Invalid manifest' }
    $file=Join-Path $PSScriptRoot $Matches[2]
    if ((Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash -ne $Matches[1]) { throw "Hash mismatch: $file" }
}
Write-Host 'Package hashes verified. Modified binaries do not have valid vendor signatures.'
if (!(Test-Path "$env:SystemRoot\System32\vcruntime140.dll")) { Write-Warning 'Install Microsoft VC++ x64 Redistributable before deployment.' }
if (!(Get-Service vmcompute -ErrorAction SilentlyContinue)) { Write-Warning 'Host Compute Service not detected; check virtualization support.' }
& $exe --version
if ($LASTEXITCODE -ne 0) { throw "Startup failed: $LASTEXITCODE" }
foreach ($policy in 'permitted-host-roots','permitted-template-registry') {
    & $exe policy show $policy
    if ($LASTEXITCODE -ne 0) { throw "Cannot read $policy" }
}
if ($Action -eq 'Check') { return }
$existing=Get-Command lorx -ErrorAction SilentlyContinue
if ($existing -and $existing.Source -ne $exe) { throw "Command already in use: $($existing.Source)" }
if ($Action -eq 'Install') { Update-LorXUserPath $true }
if ($env:Path.Split(';') -notcontains $bin) { $env:Path="$bin;$env:Path" }
Get-Command lorx
