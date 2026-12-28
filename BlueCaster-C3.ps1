[CmdletBinding()]
param(
    [ValidateSet('Left','Right','Stereo','Scan')]
    [string]$Mode = 'Left',
    [int]$Seconds = 0,
    [string]$Core = '%USERPROFILE%\AppData\Local\Temp\opencode\BlueCaster-3.1.6\portable\BlueCaster-3.1.6\bluecaster-core.exe'
)
$ErrorActionPreference = 'Stop'
if (!(Test-Path -LiteralPath $Core -PathType Leaf)) {
    throw 'Set -Core to your bluecaster-core.exe path.'
}
$remote = @'
set -e
cd ~/esp_dev/project/a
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
$cmd = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($remote.Replace([string][char]13,'')))
$listener = ssh -o BatchMode=yes -o ConnectTimeout=8 c3air-host "echo $cmd | base64 -d | bash"
if ($LASTEXITCODE -ne 0 -or -not ($listener -match '9000')) {
    throw 'H4 bridge not ready; check the board and evidence/h4-bridge.log.'
}
$bc = @('--cli','--hci-tcp','192.0.2.10:9000')
$left = '02:00:00:00:00:01'
$right = '02:00:00:00:00:02'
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
