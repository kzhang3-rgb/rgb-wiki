# validate-notes.ps1 - structure and local-link validator
# Scans every .md under a root (excluding .git) and checks:
#   1) exactly one H1 heading `#`
#   2) code fences (``` or ~~~) are properly closed
#   3) relative links outside fences resolve (skips URL schemes, //, /, #, <, ~;
#      strips everything after ? and #)
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\validate-notes.ps1
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\validate-notes.ps1 -Root "g:\trae\git\rgb-wiki"
# Outputs four lines: FILES= / H1_ERRORS= / FENCE_ERRORS= / LINK_ERRORS= (then details)
# NOTE: keep this file ASCII-only so it runs the same under Windows PowerShell 5.1 and pwsh 7.

param(
    [string]$Root = ''
)

$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

if ([string]::IsNullOrWhiteSpace($Root)) {
    # Script lives at <root>/.trae/skills/<skill>/scripts/ ; walk up to the dir containing .git
    $dir = $PSScriptRoot
    $found = ''
    while ($dir) {
        if (Test-Path -LiteralPath (Join-Path $dir '.git')) { $found = $dir; break }
        $parent = Split-Path -Parent $dir
        if (-not $parent -or $parent -eq $dir) { break }
        $dir = $parent
    }
    if (-not $found) {
        $cand = Join-Path $PSScriptRoot '..\..\..\..'
        if (Test-Path -LiteralPath $cand) { $found = (Resolve-Path -LiteralPath $cand).Path }
    }
    if (-not $found) { throw 'Cannot locate repository root; pass -Root explicitly.' }
    $Root = $found
}

$Root = (Resolve-Path -LiteralPath $Root).Path
$rootFull = $Root.TrimEnd([char]'\', [char]'/')
$prefixLen = $rootFull.Length

function Get-RelPath([string]$full) {
    if ($full.Length -gt $prefixLen -and $full.StartsWith($rootFull, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $full.Substring($prefixLen).TrimStart([char]'\', [char]'/')
    }
    return $full
}

# Link target prefixes to skip: any URL scheme, //, /, #, <, ~
$skipPrefix = '^([A-Za-z][A-Za-z0-9+.\-]*:|//|/|#|<|~)'

$files = Get-ChildItem -Path $Root -Recurse -File -Filter *.md |
    Where-Object { $_.FullName -notmatch '[\\/]\.git[\\/]' }

$h1Errors = 0
$fenceErrors = 0
$linkErrors = 0
$linkDetail = @()

foreach ($f in $files) {
    $text = Get-Content -Path $f.FullName -Raw -Encoding UTF8
    if ($null -eq $text) { $text = '' }
    $lines = $text -split "`r?`n"
    $rel = Get-RelPath $f.FullName

    $h1 = 0
    $inFence = $false
    $fenceChar = ''
    $fenceLen = 0
    $idx = 0

    foreach ($ln in $lines) {
        $idx++
        # Fence: opening and closing must use the same symbol, closer not shorter than opener
        if ($ln -match '^\s*(`{3,}|~{3,})') {
            $mark = $matches[1]
            $ch = [string]$mark[0]
            if (-not $inFence) {
                $inFence = $true; $fenceChar = $ch; $fenceLen = $mark.Length
            }
            elseif ($ch -eq $fenceChar -and $mark.Length -ge $fenceLen) {
                $inFence = $false
            }
            continue
        }
        if ($inFence) { continue }

        if ($ln -match '^#\s') { $h1++ }

        # Strip inline code spans (single backticks) so examples are not treated as real links
        $scan = [regex]::Replace($ln, '`[^`]*`', '')
        foreach ($mm in [regex]::Matches($scan, '\]\(([^)]+)\)')) {
            $target = $mm.Groups[1].Value.Trim()
            if ($target -match $skipPrefix) { continue }
            # Keep only the path part: drop #anchor and ?query
            $pathPart = ($target -split '[#?]')[0]
            if ([string]::IsNullOrWhiteSpace($pathPart)) { continue }
            $pathPart = $pathPart.Trim('<', '>').Trim('"')
            $decoded = [System.Uri]::UnescapeDataString($pathPart)
            $full = Join-Path $f.DirectoryName $decoded
            if (-not (Test-Path -LiteralPath $full)) {
                $linkErrors++
                $linkDetail += ("LINKERR {0}:{1} -> {2}" -f $rel, $idx, $target)
            }
        }
    }

    if ($inFence) { $fenceErrors++; Write-Output ("FENCEERR {0} (unterminated code fence)" -f $rel) }
    if ($h1 -ne 1) { $h1Errors++; Write-Output ("H1ERR {0} (h1={1})" -f $rel, $h1) }
}

Write-Output ("FILES={0}" -f $files.Count)
Write-Output ("H1_ERRORS={0}" -f $h1Errors)
Write-Output ("FENCE_ERRORS={0}" -f $fenceErrors)
Write-Output ("LINK_ERRORS={0}" -f $linkErrors)
if ($linkDetail.Count -gt 0) { $linkDetail | ForEach-Object { Write-Output $_ } }
