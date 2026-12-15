param([switch]$SessionStart)
$ErrorActionPreference = 'Stop'

if ($SessionStart) {
    if (!(Test-Path -LiteralPath QUEUE.md -PathType Leaf)) { return }
    if (!$env:PLUGIN_ROOT) { throw 'Codex did not supply the plugin folder.' }
    "Lelebet: this project is adopted. Read the Lelebet rules at $(Join-Path $env:PLUGIN_ROOT 'skill-nonspecific-rules.md') before answering and follow them for the session."
    "Lelebet: the project list is at $(Join-Path $HOME '.lelebet/projects.md')"
}

if (!(Test-Path -LiteralPath MAP.md -PathType Leaf)) { return }

function Get-ProjectFile([string]$Directory) {
    foreach ($item in Get-ChildItem -LiteralPath $Directory -Force -ErrorAction SilentlyContinue) {
        if ($item.Name.StartsWith('.') -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { continue }
        if ($item.PSIsContainer) {
            if ($item.Name -notin @('node_modules', 'venv', '__pycache__')) { Get-ProjectFile $item.FullName }
        } else {
            $item.FullName.Substring($projectPrefix.Length).Replace('\', '/')
        }
    }
}

$entries = @(foreach ($line in Get-Content -LiteralPath MAP.md -Encoding UTF8) {
    if ($line -match ('^\s*[-*]\s+' + [char]96 + '([^' + [char]96 + ']+)' + [char]96)) {
        $entry = $Matches[1].Replace('\', '/').TrimEnd('/') -replace '^\./', ''
        $pattern = [regex]::Escape($entry).Replace('\*', '.*')
        [pscustomobject]@{ Path = $entry; Pattern = "^$pattern$"; HasStar = $entry.Contains('*') }
    }
})

function Test-Covered([string]$Path, [bool]$Folder) {
    foreach ($entry in $entries) {
        if ($Folder -and $entry.Path.StartsWith("$Path/", [StringComparison]::OrdinalIgnoreCase)) { return $true }
        if ($entry.HasStar) {
            if (!$Folder -and $Path -match $entry.Pattern) { return $true }
            continue
        }
        if ($Path -eq $entry.Path -or $Path.StartsWith("$($entry.Path)/", [StringComparison]::OrdinalIgnoreCase)) { return $true }
        if (!$Folder -and !$entry.Path.Contains('/') -and ($Path.Split('/')[-1] -eq $entry.Path)) { return $true }
    }
    return $false
}

$projectPrefix = (Get-Location).ProviderPath.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
$files = $null
if (Get-Command git -ErrorAction SilentlyContinue) {
    # NUL-delimited output preserves spaces, quotes and non-ASCII names.
    $start = New-Object Diagnostics.ProcessStartInfo
    $start.FileName = 'git'
    $start.Arguments = 'ls-files -z --cached --others --exclude-standard -- .'
    $start.WorkingDirectory = (Get-Location).ProviderPath
    $start.UseShellExecute = $false
    $start.RedirectStandardOutput = $true
    $start.RedirectStandardError = $true
    $start.StandardOutputEncoding = [Text.Encoding]::UTF8
    $process = [Diagnostics.Process]::Start($start)
    try {
        $diagnostic = $process.StandardError.ReadToEndAsync()
        $listed = $process.StandardOutput.ReadToEnd()
        $process.WaitForExit()
        $null = $diagnostic.GetAwaiter().GetResult()
        if ($process.ExitCode -eq 0) {
            $files = @($listed.Split([char]0) |
                Where-Object { $_ -and (Test-Path -LiteralPath $_ -PathType Leaf) })
        }
    } finally {
        $process.Dispose()
    }
}
if ($null -eq $files) { $files = @(Get-ProjectFile (Get-Location).ProviderPath) }

$found = [Collections.Generic.List[string]]::new()
$checked = @{}
$seen = @{}
foreach ($file in $files) {
    $path = $file.Replace('\', '/')
    if ($seen.ContainsKey($path)) { continue }
    $seen[$path] = $true
    $parts = $path.Split('/')
    $top = $parts[0]
    if ($top -in @('queue.md', 'spec.md', 'map.md', 'agents.md', 'claude.md', 'research', 'queue-attachments', 'temp')) { continue }
    if ($path -match '(^|/)\.|(^|/)(node_modules|venv|__pycache__)/') { continue }
    if ($parts.Length -gt 1) {
        if (!$checked.ContainsKey($top)) {
            $checked[$top] = Test-Covered $top $true
            if (!$checked[$top]) { $found.Add("$top/") }
        }
        if (!$checked[$top]) { continue }
    }
    if ($path -match '\.(md|txt|rtf|pdf|docx?|pptx?|xlsx?|csv|odt|ods|odp|png|jpe?g|gif|webp|svg|ics)$' -and !(Test-Covered $path $false)) {
        $found.Add($path)
    }
}

if (!$found.Count) { return }
$display = ''
for ($index = 0; $index -lt $found.Count; $index++) {
    $next = $found[$index]
    if ($display) { $next = ", $next" }
    if (($display.Length + $next.Length) -gt 1200) {
        $more = "and $($found.Count - $index) more"
        if ($display) { $display += ", $more" } else { $display = $more }
        break
    }
    $display += $next
}
$noun = if ($found.Count -eq 1) { 'path' } else { 'paths' }
"Lelebet: $($found.Count) $noun that no line in MAP.md covers: $display"
