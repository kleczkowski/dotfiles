$env:PYTHONUTF8 = "1"
$env:BUN_INSTALL = Join-Path $HOME ".bun"
$env:Path = "$(Join-Path $env:BUN_INSTALL 'bin');$(Join-Path $HOME '.cargo\bin');$env:Path"

if (Get-Command fnm -ErrorAction SilentlyContinue) {
    fnm env --use-on-cd --shell powershell | Out-String | Invoke-Expression
}

$vswhere = "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe"
if (Test-Path $vswhere) {
    $vsInstallPath = & $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
    $devShellModule = Join-Path $vsInstallPath "Common7\Tools\Microsoft.VisualStudio.DevShell.dll"

    if ($vsInstallPath -and (Test-Path $devShellModule)) {
        Import-Module $devShellModule
        Enter-VsDevShell -VsInstallPath $vsInstallPath -SkipAutomaticLocation -DevCmdArguments "-arch=x64 -host_arch=x64"
    }
}
