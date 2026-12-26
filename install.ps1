$ErrorActionPreference = "Stop"
$src = $PSScriptRoot

$targets = @(
    @{ Dir = "$env:USERPROFILE\.claude\commands";          Src = "claude\*.md" },
    @{ Dir = "$env:USERPROFILE\.config\opencode\commands"; Src = "opencode\*.md" },
    @{ Dir = "$env:USERPROFILE\.agents\skills";            Src = "codex\*" }
)

foreach ($t in $targets) {
    New-Item -ItemType Directory -Force $t.Dir | Out-Null
    Copy-Item -Path (Join-Path $src $t.Src) -Destination $t.Dir -Recurse -Force
}

Write-Host "Installed Super Prompt Generator for Claude Code, OpenCode, and Codex."
Write-Host "Restart your agents, then try:"
Write-Host "  Claude Code / OpenCode: /superprompt <your prompt>"
Write-Host "  Codex:                  `$superprompt <your prompt>"
