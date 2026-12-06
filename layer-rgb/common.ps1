$ErrorActionPreference = "Stop"
$Image = "zmkfirmware/zmk-build-arm:3.5"
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$Scripts = Join-Path $PSScriptRoot "scripts"

# zephyr/ and modules/ live in Docker volumes: far faster than a Windows bind mount.
function Invoke-ZmkContainer([string]$Script, [string[]]$ExtraArgs = @(), [string[]]$ExtraMounts = @()) {
    $mounts = @(
        "-v", "${RepoRoot}:/workspaces/zmk",
        "-v", "zmk-k1-zephyr:/workspaces/zmk/zephyr",
        "-v", "zmk-k1-modules:/workspaces/zmk/modules",
        "-v", "${Scripts}:/s"
    ) + $ExtraMounts
    # Scripts may have CRLF line endings after a Windows checkout.
    $cmd = "tr -d '\r' < /s/$Script > /tmp/run.sh && bash /tmp/run.sh $($ExtraArgs -join ' ')"
    docker run --rm @mounts -w /workspaces/zmk $Image bash -c $cmd
    if ($LASTEXITCODE -ne 0) { throw "$Script failed (exit $LASTEXITCODE)" }
}
