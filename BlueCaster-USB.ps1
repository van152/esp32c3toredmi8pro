[CmdletBinding()]
param(
    [switch]$Detach,
    [switch]$Interactive,
    [switch]$LocalUsb = $true,
    [string]$Gui = '%USERPROFILE%\AppData\Local\Temp\opencode\BlueCaster-3.1.6\portable\BlueCaster-3.1.6\bluecaster.exe'
)
$ErrorActionPreference = 'Stop'
$usbip = Join-Path $env:ProgramFiles 'USBip\usbip.exe'
$server = if ($LocalUsb) { '127.0.0.1' } else { '192.0.2.10' }
$bus = '1-3'
$instance = 'USB\VID_303A&PID_F0C3\C3AIR020000000005'

function Get-C3Port {
    $ports = (& $usbip port 2>&1 | Out-String)
    if ($LASTEXITCODE) { throw "usbip port: $ports" }
    foreach ($block in ($ports -split '(?m)(?=^Port\s+\d+:)')) {
        if ($block -match '(?im)^\s*->\s*usbip://(?:192\.0\.2\.10|127\.0\.0\.1):3240/1-3\s*$' -and
            $block -match '(?i)303a:f0c3' -and $block -match '^Port\s+(\d+):') {
            return [int]$Matches[1]
        }
    }
    return 0
}

# The desktop backend can keep an invalid WinUSB handle after a hot unplug.
# Only recover a recorded C3 disconnect, never an active or different adapter.
function Repair-StaleC3 {
    $log = Join-Path $env:APPDATA ("BlueCaster\logs\" + (Get-Date -Format 'yyyy-MM-dd') + "\core.log")
    $backend = Get-Process -Name bluecaster-core -ErrorAction SilentlyContinue | Select-Object -First 1
    if (!$backend -or !(Test-Path -LiteralPath $log)) { return }
    $last = Get-Content -LiteralPath $log -Encoding UTF8 -Tail 300 |
        Where-Object { $_ -match 'USB: opened |HCI transport failed:.*device disconnected|USB: closed|BTstack shut down' } |
        Select-Object -Last 2
    if (@($last).Count -ne 2 -or $last[0] -notmatch 'USB: opened 303A:F0C3' -or
        $last[1] -notmatch 'HCI transport failed:.*device disconnected') { return }
    $at = [datetime]::ParseExact($last[1].Substring(0,23),'yyyy-MM-dd HH:mm:ss.fff',[cultureinfo]::InvariantCulture)
    if ($at -lt $backend.StartTime) { return }
    Add-Type -AssemblyName UIAutomationClient
    Add-Type -AssemblyName UIAutomationTypes
    $end = [datetime]::UtcNow.AddSeconds(6)
    do {
        $w = Get-Process -Name bluecaster -ErrorAction SilentlyContinue |
            Where-Object { $_.Path -eq $Gui -and $_.MainWindowHandle } | Select-Object -First 1
        if ($w) { break }
        Start-Sleep -Milliseconds 300
    } while ([datetime]::UtcNow -lt $end)
    if (!$w) { throw 'Open BlueCaster > Adapters > Restart Bluetooth.' }
    $root = [Windows.Automation.AutomationElement]::FromHandle($w.MainWindowHandle)
    $all = [Windows.Automation.TreeScope]::Descendants
    $any = [Windows.Automation.Condition]::TrueCondition
    $invoke = [Windows.Automation.InvokePattern]::Pattern
    $page = $root.FindAll($all,$any) | Where-Object {
        $_.Current.ControlType -eq [Windows.Automation.ControlType]::Hyperlink -and
        $_.Current.Name -in @('适配器','Adapters')
    } | Select-Object -First 1
    if (!$page) { throw 'Open BlueCaster > Adapters > Restart Bluetooth.' }
    $page.GetCurrentPattern($invoke).Invoke()
    Start-Sleep -Milliseconds 900
    $items = $root.FindAll($all,$any)
    $button = $items | Where-Object { $_.Current.Name -in @('重启蓝牙','Restart Bluetooth') } | Select-Object -First 1
    if (!$button -or !($items | Where-Object { $_.Current.Name -like '*ESP32-C3 LE Audio HCI*' })) {
        throw 'Cannot confirm the C3 adapter page. Restart Bluetooth in BlueCaster.'
    }
    $button.GetCurrentPattern($invoke).Invoke()
    Write-Host 'Asked BlueCaster to release the disconnected C3 handle.'
}

function Start-C3Server {
    $remote = @'
set -eo pipefail
cd ~/esp_dev/project/a
listening() { ss -H -ltn "sport = :$1" | awk 'NF {ok=1} END {exit !ok}'; }
start() {
    port=$1
    program=$2
    log=$3
    if listening "$port"; then return; fi
    nohup python3 -u "$program" >>"$log" 2>&1 </dev/null &
    pid=$!
    for i in {1..70}; do
        if ! kill -0 "$pid" 2>/dev/null; then break; fi
        if listening "$port"; then return; fi
        sleep .1
    done
    echo "$program did not start: check $log" >&2
    exit 1
}
test -c /dev/ttyACM0 || { echo 'ESP32-C3 /dev/ttyACM0 not present' >&2; exit 1; }
source ~/esp_dev/activate.sh >/dev/null 2>&1
if ! listening 9000; then
    if fuser /dev/ttyACM0 >/dev/null 2>&1; then echo 'Serial port in use' >&2; exit 1; fi
    test -w /dev/ttyACM0 || esp-usb --grant
fi
start 9000 bridge_h4_tcp.py evidence/h4-bridge.log
start 3240 usbip_h4.py evidence/usbip-h4.log
'@
    $b64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($remote.Replace([string][char]13,'')))
    ssh -o BatchMode=yes -o ConnectTimeout=7 c3air-host "echo $b64 | base64 -d | bash"
    if ($LASTEXITCODE) { throw 'Ubuntu bridge startup failed. Check ssh c3air-host and USB.' }
}

try {
    if (!(Test-Path -LiteralPath $usbip -PathType Leaf)) { throw 'Install the signed x64 usbip-win2 package first.' }
    $port = Get-C3Port
    $newMount = !$port
    if ($Detach) {
        if ($port) {
            if (!(Get-PnpDevice -PresentOnly -InstanceId $instance -ErrorAction SilentlyContinue)) {
                throw 'Cannot verify the C3 serial. No device was detached.'
            }
            & $usbip detach -p $port
            if ($LASTEXITCODE) { throw "Detach failed: port $port" }
        }
        Write-Host 'C3Air USB/IP detached.'
        exit 0
    }
    if (!(Test-Path -LiteralPath $Gui -PathType Leaf)) { throw 'BlueCaster was moved. Specify -Gui with the path to bluecaster.exe.' }
    Start-C3Server
    if (!$port) {
        if ($LocalUsb) {
            $python = (Get-Command python.exe -CommandType Application | Select-Object -First 1).Source
            $relay = Join-Path $PSScriptRoot 'usbip_h4.py'
            $log = Join-Path $PSScriptRoot 'evidence\local-usb.log'
            $proc = Start-Process $python -ArgumentList @('-u',('"'+$relay+'"'),'--local-usb') -WindowStyle Hidden -RedirectStandardError $log -PassThru
            $limit = [datetime]::UtcNow.AddSeconds(10)
            do {
                if ($proc.HasExited) { throw 'Loopback server exited before attachment.' }
                $listening = Get-NetTCPConnection -LocalAddress 127.0.0.1 -LocalPort 3240 -State Listen -OwningProcess $proc.Id -ErrorAction SilentlyContinue
                if ($listening) { break }
                Start-Sleep -Milliseconds 150
            } while ([datetime]::UtcNow -lt $limit)
            if (!$listening) { $proc.Kill(); throw 'Loopback server did not bind.' }
        }
        & $usbip attach -r $server -b $bus --once --receive-mode low-latency
        if ($LASTEXITCODE) {
            if ($LocalUsb -and !$proc.HasExited) { $proc.Kill() }
            throw 'Attach failed. Check USBip host controller, the direct Ethernet link and port 3240.'
        }
        $port = Get-C3Port
        if (!$port) { throw 'The expected C3Air device was not imported.' }
    }
    $until = [datetime]::UtcNow.AddSeconds(16)
    do {
        $dev = Get-PnpDevice -PresentOnly -InstanceId $instance -ErrorAction SilentlyContinue
        if ($dev -and $dev.Status -eq 'OK' -and $dev.Service -eq 'WinUSB') { break }
        Start-Sleep -Milliseconds 500
    } while ([datetime]::UtcNow -lt $until)
    if (!$dev -or $dev.Status -ne 'OK' -or $dev.Service -ne 'WinUSB') {
        throw "Expected Microsoft WinUSB on $instance. Check Device Manager; no other driver has been changed."
    }
    Write-Host "ESP32-C3 LE Audio HCI: USB/IP port $port, WinUSB OK"
    Start-Process -FilePath $Gui -WorkingDirectory (Split-Path -Parent $Gui)
    $prefs = Join-Path $env:APPDATA 'BlueCaster\settings.json'
    if ((Test-Path -LiteralPath $prefs) -and
        (([IO.File]::ReadAllText($prefs,[Text.Encoding]::UTF8) | ConvertFrom-Json).adapter_id -ne $instance)) {
        Write-Warning 'In BlueCaster choose Adapters > ESP32-C3 LE Audio HCI > Use this adapter.'
        if ($Interactive) { [void](Read-Host 'Press Enter to close') }
    } elseif ($newMount -and (Test-Path -LiteralPath $prefs)) {
        try { Repair-StaleC3 }
        catch { Write-Warning "Hot-plug recovery: $($_.Exception.Message)" }
    }
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
    if ($Interactive) { [void](Read-Host 'Press Enter to close') }
    exit 1
}
