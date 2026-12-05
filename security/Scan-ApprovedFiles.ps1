# Fail-closed scan of tracked text allowlist. Emits findings by category and path only.
[CmdletBinding()]
param([string]$Root = (Split-Path -Parent $PSScriptRoot))

$ErrorActionPreference = 'Stop'
$rootPath = (Resolve-Path -LiteralPath $Root).Path
$allowlistPath = Join-Path $rootPath 'security\approved-files.txt'
$files = @(Get-Content -LiteralPath $allowlistPath | Where-Object { $_ -and $_ -notmatch '^#' })
if (!$files -or $files.Count -ne @($files | Select-Object -Unique).Count) {
    throw 'Empty or duplicate file allowlist'
}

$patterns=[ordered]@{
 KeyFormats='(?i)(?:\b(?:sk-(?:proj-|svcacct-)?|gh[pousr]_|github_pat_|xox[baprs]-|AIza|[AR]KIA)[A-Z0-9_-]{16,}\b|-----BEGIN [A-Z ]*PRIVATE KEY-----|eyJ[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,}\.[A-Za-z0-9_-]{8,})'
 CredentialAssignment='(?im)\b(?:authorization|set-cookie|cookie|password|passwd|secret|access[_-]?token|refresh[_-]?token|oauth[_-]?code|api[_-]?key|code[_-]?verifier|client[_-]?secret)\s*[:=]\s*["'']?(?:bearer[ \t]+)?[A-Za-z0-9_/+=.-]{16,}'
 Header='(?im)^\s*(?:Authorization|Proxy-Authorization|Cookie|Set-Cookie):\s*\S'
 OAuth='(?i)https?://[^\s<>"]+(?:/auth/callback|/oauth/callback|[?&](?:code|state|code_verifier|access_token|refresh_token)=)'
 Personal='(?i)\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}\b|\bS-1-5-21-(?:\d+-){2,}\d+|[A-Z]:[\\/](?:Users|Documents and Settings)[\\/][A-Z0-9._-]+|\\\\[^\\\s]+\\Users\\'
 LongOpaque='(?m)(?<![A-Za-z0-9_])[A-Za-z0-9_+/=-]{80,}(?![A-Za-z0-9_])'
}
function Scan-Text([string]$text,[string]$name){
 foreach($category in $patterns.Keys){if($text -match $patterns[$category]){throw "Privacy scan flagged $name ($category)"}}
 if($text -match '\x00'){throw "Non-text file $name"}
}

foreach ($name in $files) {
    if ($name -notmatch '^(?:[a-z0-9_.-]+/)*[a-z0-9_.-]+$' -or $name -match '(?:^|/)\.\.?(?:/|$)') {
        throw 'Invalid relative path in allowlist'
    }
    $path = Join-Path $rootPath $name
    $item = Get-Item -LiteralPath $path
    if ($item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -or $item.Length -gt 1048576) {
        throw "Refusing nonregular or oversized file $name"
    }
    $decoded = [Text.UTF8Encoding]::new($false, $true).GetString([IO.File]::ReadAllBytes($path))
    Scan-Text $decoded $name
}
"Scanned $($files.Count) approved files. No pattern matches."
