# One-time setup of the west workspace (Zephyr + modules) in Docker volumes.
. (Join-Path $PSScriptRoot "common.ps1")

docker pull $Image

Write-Host ">> west update in container"
$missing = Invoke-ZmkContainer "west-update.sh" | Where-Object { $_ -like "MISSING *" }
if (-not $missing) { Write-Host ">> workspace complete"; return }

# Projects that still failed in the container are fetched with the host's git instead.
$deps = Join-Path $PSScriptRoot ".deps"
foreach ($line in $missing) {
    $null, $url, $rev, $path = $line -split " "
    $dir = Join-Path $deps $path
    if (Test-Path $dir) { Remove-Item -Recurse -Force $dir }
    New-Item -ItemType Directory -Force $dir | Out-Null
    git -C $dir -c core.autocrlf=false init -q
    git -C $dir config core.autocrlf false
    git -C $dir fetch -q --depth 1 $url $rev
    if ($LASTEXITCODE -ne 0) { throw "fetch failed: $url $rev" }
    git -C $dir checkout -q FETCH_HEAD
    Write-Host ">> fetched $path on host"
}

Invoke-ZmkContainer "install-deps.sh" -ExtraMounts @("-v", "${deps}:/deps")
Write-Host ">> workspace complete"
