# validate-notes.ps1 - structure, local-link, and style validator
# Scans every .md under a root (excluding .git, .trae, .tmp, node_modules) and checks:
#   1) exactly one H1 heading `#`
#   2) code fences (``` or ~~~) are properly opened and closed (CommonMark-aware)
#   3) relative links outside fences/inline-code resolve with exact case within repo root,
#      rejecting local absolute paths (/, ~, C:\, file:)
#   4) no inline LaTeX `\(...\)` outside fences/inline-code
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\validate-notes.ps1
#   powershell -NoProfile -ExecutionPolicy Bypass -File .\validate-notes.ps1 -Root "g:\trae\git\rgb-wiki"
# Outputs: FILES= / H1_ERRORS= / FENCE_ERRORS= / LINK_ERRORS= / LATEX_ERRORS= (then details)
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

$Root = [IO.Path]::GetFullPath((Resolve-Path -LiteralPath $Root).Path)
$rootFull = $Root.TrimEnd([char]'\', [char]'/')
$rootPrefix = $rootFull + [IO.Path]::DirectorySeparatorChar
$prefixLen = $rootFull.Length

function Get-RelPath([string]$full) {
    if ($full.Length -gt $prefixLen -and $full.StartsWith($rootFull, [System.StringComparison]::OrdinalIgnoreCase)) {
        return $full.Substring($prefixLen).TrimStart([char]'\', [char]'/')
    }
    return $full
}

function Test-UnderRoot([string]$path) {
    $norm = $path.TrimEnd([char]'\', [char]'/')
    if ($norm.Equals($rootFull, [System.StringComparison]::OrdinalIgnoreCase)) { return $true }
    return $norm.StartsWith($rootPrefix, [System.StringComparison]::OrdinalIgnoreCase)
}

# Remove CommonMark inline code spans (supports arbitrary backtick run lengths).
function Remove-InlineCode([string]$line) {
    $sb = [System.Text.StringBuilder]::new($line.Length)
    $len = $line.Length
    $i = 0
    while ($i -lt $len) {
        if ($line[$i] -eq '`') {
            $runStart = $i
            while ($i -lt $len -and $line[$i] -eq '`') { $i++ }
            $ticks = $i - $runStart
            $j = $i
            $matched = $false
            while ($j -lt $len) {
                if ($line[$j] -eq '`') {
                    $closeStart = $j
                    while ($j -lt $len -and $line[$j] -eq '`') { $j++ }
                    if (($j - $closeStart) -eq $ticks) {
                        $i = $j
                        $matched = $true
                        break
                    }
                }
                else {
                    $j++
                }
            }
            if (-not $matched) {
                [void]$sb.Append($line.Substring($runStart, $ticks))
            }
        }
        else {
            [void]$sb.Append($line[$i])
            $i++
        }
    }
    return $sb.ToString()
}

# Extract inline link destinations `](...)` (supports <angle>, optional titles, balanced parens)
# and reference link definitions `[label]: destination`.
function Get-MarkdownLinkTargets([string]$line, [System.Text.StringBuilder]$prose) {
    $targets = [System.Collections.Generic.List[string]]::new()

    if ($line -match '^\s{0,3}\[[^\]]+\]:\s*(?:<([^<>]+)>|(\S+))') {
        $refTarget = if ($matches[1]) { $matches[1].Trim() } else { $matches[2].Trim() }
        if ($refTarget) {
            [void]$targets.Add($refTarget)
            if ($null -ne $prose) {
                $offset = $matches[0].LastIndexOf($refTarget, [StringComparison]::Ordinal)
                for ($k = $offset; $k -lt $offset + $refTarget.Length; $k++) { $prose[$k] = ' ' }
            }
        }
        return ,$targets
    }

    $len = $line.Length
    $i = 0
    while ($i -lt ($len - 1)) {
        if ($line[$i] -eq ']' -and $line[$i + 1] -eq '(') {
            $j = $i + 2
            while ($j -lt $len -and [char]::IsWhiteSpace($line[$j])) { $j++ }
            if ($j -ge $len) { break }

            if ($line[$j] -eq '<') {
                $j++
                $start = $j
                while ($j -lt $len -and $line[$j] -ne '>') { $j++ }
                if ($j -lt $len -and $line[$j] -eq '>') {
                    $dest = $line.Substring($start, $j - $start).Trim()
                    $j++
                    while ($j -lt $len -and $line[$j] -ne ')') { $j++ }
                    if ($j -lt $len -and $line[$j] -eq ')') {
                        if ($dest) { [void]$targets.Add($dest) }
                        if ($null -ne $prose) { for ($k = $start; $k -lt $start + $dest.Length; $k++) { $prose[$k] = ' ' } }
                        $i = $j + 1
                        continue
                    }
                }
                $i += 2
                continue
            }

            $start = $j
            $destEnd = -1
            $depth = 0
            $titleEnd = ''
            $closed = $false
            while ($j -lt $len) {
                $c = $line[$j]
                if ($c -eq '\' -and ($j + 1) -lt $len) {
                    $j += 2
                    continue
                }
                if ($titleEnd) {
                    if ($c -eq $titleEnd) { $titleEnd = '' }
                    $j++
                    continue
                }
                if ($destEnd -lt 0 -and [char]::IsWhiteSpace($c)) {
                    $destEnd = $j
                    while ($j -lt $len -and [char]::IsWhiteSpace($line[$j])) { $j++ }
                    if ($j -lt $len -and $line[$j] -in @('"', "'", '(')) {
                        $titleEnd = if ($line[$j] -eq '(') { ')' } else { $line[$j] }
                        $j++
                    }
                    continue
                }
                elseif ($c -eq '(') {
                    $depth++
                }
                elseif ($c -eq ')') {
                    if ($depth -eq 0) {
                        if ($destEnd -lt 0) { $destEnd = $j }
                        $closed = $true
                        break
                    }
                    $depth--
                }
                $j++
            }
            if ($closed -and $destEnd -gt $start) {
                $dest = $line.Substring($start, $destEnd - $start).Trim()
                if ($dest) { [void]$targets.Add($dest) }
                if ($null -ne $prose) { for ($k = $start; $k -lt $destEnd; $k++) { $prose[$k] = ' ' } }
                $i = $j + 1
                continue
            }
            $i += 2
            continue
        }
        $i++
    }
    return ,$targets
}

# Cache actual entry names so repeated index links do not rescan the same directory.
$dirEntries = [System.Collections.Generic.Dictionary[string,object]]::new([StringComparer]::OrdinalIgnoreCase)
function Test-ExactRelativePath([string]$baseDir, [string]$relative) {
    $dir = $baseDir
    foreach ($part in ($relative -split '[\\/]')) {
        if (-not [IO.Directory]::Exists($dir)) { return $false }
        if ($part -eq '' -or $part -eq '.') { continue }
        if ($part -eq '..') {
            $parent = [IO.Directory]::GetParent($dir)
            if ($null -eq $parent) { return $false }
            $dir = $parent.FullName
            if (-not (Test-UnderRoot $dir)) { return $false }
            continue
        }
        if (-not $dirEntries.ContainsKey($dir)) {
            $names = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
            foreach ($entry in [IO.Directory]::EnumerateFileSystemEntries($dir)) {
                [void]$names.Add([IO.Path]::GetFileName($entry))
            }
            $dirEntries[$dir] = $names
        }
        if (-not $dirEntries[$dir].Contains($part)) { return $false }
        $dir = [IO.Path]::Combine($dir, $part)
    }
    if (-not (Test-UnderRoot $dir)) { return $false }
    return (Test-Path -LiteralPath $dir)
}

# External URL schemes (2+ chars so Windows drive letters like C:\ are NOT skipped), protocol-relative //, or same-file #anchor.
$externalPrefix = '^(?:(?!(?i)file:)[A-Za-z][A-Za-z0-9+.\-]+:|//|#)'
$forbiddenAbsPrefix = '^(?:/(?!/)|~|[A-Za-z]:[\\/]|(?i)file:)'

$files = Get-ChildItem -LiteralPath $Root -Recurse -File -Filter *.md |
    Where-Object { (Get-RelPath $_.FullName) -notmatch '(?:^|[\\/])(?:\.git|\.trae|\.tmp|node_modules)[\\/]' }

$h1Errors = 0
$fenceErrors = 0
$linkErrors = 0
$latexErrors = 0
$linkDetail = @()
$latexDetail = @()

foreach ($f in $files) {
    $text = Get-Content -LiteralPath $f.FullName -Raw -Encoding UTF8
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
        if (-not $inFence) {
            if ($ln -match '^\s*(`{3,}|~{3,})(.*)$') {
                $mark = $matches[1]
                $rest = $matches[2]
                $ch = [string]$mark[0]
                # CommonMark: info string of a backtick fence cannot contain backticks.
                if ($ch -eq '~' -or $rest.IndexOf('`') -lt 0) {
                    $inFence = $true; $fenceChar = $ch; $fenceLen = $mark.Length
                    continue
                }
            }
        }
        else {
            # CommonMark: closing fence must use same char, >= opening length, and only trailing whitespace.
            if ($ln -match '^\s*(`{3,}|~{3,})\s*$') {
                $mark = $matches[1]
                $ch = [string]$mark[0]
                if ($ch -eq $fenceChar -and $mark.Length -ge $fenceLen) {
                    $inFence = $false
                }
            }
            continue
        }

        if ($ln -match '^#\s') { $h1++ }

        $scan = Remove-InlineCode $ln

        # Escaped parentheses inside a link destination describe a filename, not math.
        $prose = if ($scan.Contains('\(')) { [System.Text.StringBuilder]::new($scan) }
        $targets = Get-MarkdownLinkTargets $scan $prose
        if ($null -ne $prose -and $prose.ToString() -match '\\\(.+?\\\)') {
            $latexErrors++
            $latexDetail += ("LATEXERR {0}:{1} -> {2}" -f $rel, $idx, $matches[0])
        }

        foreach ($target in $targets) {
            if ($target -match $forbiddenAbsPrefix) {
                $linkErrors++
                $linkDetail += ("LINKERR {0}:{1} -> {2} (forbidden local/absolute path)" -f $rel, $idx, $target)
                continue
            }
            if ($target -match $externalPrefix) { continue }
            $pathPart = ($target -split '[#?]')[0]
            if ([string]::IsNullOrWhiteSpace($pathPart)) { continue }
            $pathPart = $pathPart.Trim('"')
            $decoded = [System.Uri]::UnescapeDataString(($pathPart -replace '\\([()])', '$1'))
            if (-not (Test-ExactRelativePath $f.DirectoryName $decoded)) {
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
Write-Output ("LATEX_ERRORS={0}" -f $latexErrors)
if ($files.Count -eq 0) { Write-Output 'SCANERR no Markdown files found under the selected root'; exit 1 }
if ($linkDetail.Count -gt 0) { $linkDetail | ForEach-Object { Write-Output $_ } }
if ($latexDetail.Count -gt 0) { $latexDetail | ForEach-Object { Write-Output $_ } }
if ($h1Errors -or $fenceErrors -or $linkErrors -or $latexErrors) { exit 1 }
exit 0
