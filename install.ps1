$ErrorActionPreference = 'Stop'

$binPath = Join-Path $PSScriptRoot 'bin'
foreach ($requiredFile in 'bin\codex-auth.cmd', 'codex-auth.cmd', 'codex-auth.ps1') {
    if (-not (Test-Path -LiteralPath (Join-Path $PSScriptRoot $requiredFile) -PathType Leaf)) {
        throw "Missing $requiredFile. Extract or clone the full repository before installing."
    }
}
if ($binPath.Contains(';')) {
    throw 'Move the repository to a folder without semicolons before installing.'
}

$environmentKey = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey('Environment')
try {
    $rawPath = [string]$environmentKey.GetValue(
        'Path', '', [Microsoft.Win32.RegistryValueOptions]::DoNotExpandEnvironmentNames
    )
    $binAlreadyOnPath = $false
    foreach ($entry in $rawPath.Split(';')) {
        $expandedEntry = [Environment]::ExpandEnvironmentVariables($entry.Trim().Trim('"'))
        if ($expandedEntry.TrimEnd('\', '/') -eq $binPath) {
            $binAlreadyOnPath = $true
            break
        }
    }
    if (-not $binAlreadyOnPath) {
        $newPath = if (!$rawPath -or $rawPath.EndsWith(';')) { $rawPath + $binPath }
                   else { $rawPath + ';' + $binPath }
        # Preserve both the raw value and its registry type so variables such as %USERPROFILE% still expand.
        $valueKind = if ($rawPath) { $environmentKey.GetValueKind('Path') }
                     else { [Microsoft.Win32.RegistryValueKind]::ExpandString }
        $environmentKey.SetValue('Path', $newPath, $valueKind)
    }
} finally {
    $environmentKey.Dispose()
}

# Tell Explorer to reload the user environment for newly opened terminals.
Add-Type -Name EnvironmentNotification -Namespace CodexAuth -MemberDefinition @'
[System.Runtime.InteropServices.DllImport("user32.dll", CharSet = System.Runtime.InteropServices.CharSet.Unicode)]
public static extern System.IntPtr SendMessageTimeout(
    System.IntPtr window, uint message, System.UIntPtr wParam, string lParam,
    uint flags, uint timeout, out System.UIntPtr result);
'@
$notificationResult = [UIntPtr]::Zero
[void][CodexAuth.EnvironmentNotification]::SendMessageTimeout(
    [IntPtr]0xffff, 0x001a, [UIntPtr]::Zero, 'Environment', 2, 1000, [ref]$notificationResult
)

Write-Host "codex-auth is on your user PATH ($binPath)."
Write-Host 'Open a new CMD window from Start and run: codex-auth list'
