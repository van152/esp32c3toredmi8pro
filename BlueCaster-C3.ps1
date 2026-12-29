[CmdletBinding()]
param(
    [ValidateSet('Left','Right','Stereo','Scan')]
    [string]$Mode = 'Left',
    [int]$Seconds = 0,
    [string]$Core = $env:C3AIR_CORE
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'C3Air-Link.ps1')
$bridge = Get-C3Host
$left = $env:C3AIR_LEFT
$right = $env:C3AIR_RIGHT
$address = '^(?:[0-9A-Fa-f]{2}:){5}[0-9A-Fa-f]{2}$'
if ($Mode -in @('Left','Stereo') -and (!$left -or $left -notmatch $address)) {
    throw 'Set C3AIR_LEFT to the left earbud address (XX:XX:XX:XX:XX:XX).'
}
if ($Mode -in @('Right','Stereo') -and (!$right -or $right -notmatch $address)) {
    throw 'Set C3AIR_RIGHT to the right earbud address (XX:XX:XX:XX:XX:XX).'
}
if (!$Core -or !(Test-Path -LiteralPath $Core -PathType Leaf)) {
    throw 'Set -Core to your bluecaster-core.exe path.'
}
$remote = @'
set -e
if ! ss -H -ltn 'sport = :9000' | awk 'NF {ok=1} END {exit !ok}'; then
    source ~/esp_dev/activate.sh >/dev/null 2>&1
    test -w /dev/ttyACM0 || esp-usb --grant
    nohup python3 -u bridge_h4_tcp.py >>evidence/h4-bridge.log 2>&1 </dev/null &
    pid=$!
    sleep 2
    kill -0 "$pid"
fi
ss -H -ltnp 'sport = :9000'
'@
$listener = Invoke-C3Bridge -Script $remote -Timeout 8
if (!($listener -match '9000')) {
    throw 'H4 bridge not ready; check the board and evidence/h4-bridge.log.'
}
$bc = @('--cli','--hci-tcp',"${bridge}:9000")
if ($Mode -eq 'Scan') {
    if ($Seconds -le 0) { $Seconds = 8 }
    $bc += @('--le-scan',"$Seconds")
} else {
    $device = if ($Mode -eq 'Right') { $right } else { $left }
    $bc += @('--le-audio','--le-preset','16_2_1','-m','loopback','-d',$device)
    if ($Mode -eq 'Stereo') { $bc += @('--le-device',$right) }
    if ($Seconds -gt 0) { $bc += @('--duration',"$Seconds") }
}
& $Core @bc
exit $LASTEXITCODE
