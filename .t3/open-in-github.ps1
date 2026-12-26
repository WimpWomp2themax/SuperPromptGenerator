# Opens the current project's GitHub remote in the default browser.
$u = git remote get-url origin 2>$null
if (-not $u) { Write-Error "No 'origin' git remote in this project."; exit 1 }
$u = $u -replace '\.git$', ''
if ($u -match '^git@([^:]+):(.+)$') {
    $u = "https://$($Matches[1])/$($Matches[2])"
}
elseif ($u -match '^ssh://(?:[^@]+@)?([^/]+)/(.+)$') {
    $u = "https://$($Matches[1])/$($Matches[2])"
}
Start-Process $u
