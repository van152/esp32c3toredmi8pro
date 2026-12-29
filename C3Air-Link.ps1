# Local settings live in the caller's environment, not in this repository.
function Get-C3Host {
    $ip = $null
    if (![ipaddress]::TryParse($env:C3AIR_HOST, [ref]$ip) -or
        $ip.AddressFamily -ne [Net.Sockets.AddressFamily]::InterNetwork -or
        $ip.ToString() -ne $env:C3AIR_HOST) {
        throw 'Set C3AIR_HOST to the IPv4 address of the Ubuntu bridge.'
    }
    return $ip.ToString()
}

function Invoke-C3Bridge([string]$Script, [int]$Timeout) {
    $target = if ($env:C3AIR_SSH) { $env:C3AIR_SSH } else { Get-C3Host }
    if ($target -notmatch '^[a-zA-Z0-9_][a-zA-Z0-9_.@-]*$') {
        throw 'Set C3AIR_SSH to an SSH host alias or user@host.'
    }
    # Do not interpolate a user-supplied directory into Bash syntax.
    $dir64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes([string]$env:C3AIR_DIR))
    $setup = @'
set -e
read -r client _ server _ <<< "$SSH_CONNECTION"
export C3AIR_CLIENT="$client" C3AIR_HOST="$server"
project=$(printf '%s' '_DIR64_' | base64 -d)
cd -- "${project:-$HOME/esp_dev/project/a}"
'@
    $body = $setup.Replace('_DIR64_', $dir64) + [char]10 + $Script
    $cmd = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($body.Replace([string][char]13,'')))
    ssh -o BatchMode=yes -o "ConnectTimeout=$Timeout" -- $target "echo $cmd | base64 -d | bash"
    if ($LASTEXITCODE) { throw 'Ubuntu bridge startup failed. Check the SSH target, project directory and USB.' }
}
