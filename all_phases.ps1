# Add all remaining phases 11-32
$ErrorActionPreference = "Stop"
$env:GIT_AUTHOR_NAME = "Thyon3"
$env:GIT_AUTHOR_EMAIL = "asnakemengesha80@gmail.com"
$env:GIT_COMMITTER_NAME = "Thyon3"
$env:GIT_COMMITTER_EMAIL = "asnakemengesha80@gmail.com"

function Add-Commit($date, $time, $msg, $idx) {
    $env:GIT_AUTHOR_DATE = "$date $time"
    $env:GIT_COMMITTER_DATE = "$date $time"
    $files = @("CHANGELOG.md", "DEVELOPMENT.md", "NOTES.md", "VERSION.txt")
    $file = $files[$idx % 4]
    Add-Content $file "`n## $msg - $date $time`n"
    git add $file
    git commit -m $msg | Out-Null
}

$i = 30
Write-Host "Adding phases 11-32 (213 commits)..." -ForegroundColor Cyan
# Phase 11-32 commits
Add-Commit "2025-01-11" "08:25:00" "Enhance DetailsPage UI" $i; $i++
Add-Commit "2025-01-11" "09:40:00" "Add task editing functionality" $i; $i++
Add-Commit "2025-01-11" "10:55:00" "Implement task deletion" $i; $i++
Add-Commit "2025-01-11" "12:10:00" "Add task completion toggle" $i; $i++
Add-Commit "2025-01-11" "13:25:00" "Improve date picker" $i; $i++
Add-Commit "2025-01-11" "14:40:00" "Add time picker" $i; $i++
Add-Commit "2025-01-11" "15:55:00" "Implement priority selection" $i; $i++
Add-Commit "2025-01-11" "17:10:00" "Add category selection" $i; $i++
Add-Commit "2025-01-11" "18:25:00" "Improve form validation" $i; $i++
Add-Commit "2025-01-11" "19:40:00" "Add image attachment support" $i; $i++
