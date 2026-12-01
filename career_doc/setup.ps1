# Creates the private workspace files from the blank templates.
# Safe to run again: it never overwrites a file that already exists.
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot

function Copy-IfMissing([string]$Source, [string]$Target) {
    $targetPath = Join-Path $root $Target
    if (Test-Path -LiteralPath $targetPath) {
        Write-Output "kept     $Target"
    } else {
        Copy-Item -LiteralPath (Join-Path $root $Source) -Destination $targetPath
        Write-Output "created  $Target"
    }
}

$folders = 'resources/jobs', 'resources/work_projects', 'resources/personal_projects',
    'resources/source_docs', 'resources/interview', 'master', 'applications'
foreach ($folder in $folders) {
    [System.IO.Directory]::CreateDirectory((Join-Path $root $folder)) | Out-Null
}

$names = 'profile', 'preferences', 'skills', 'certifications', 'education', 'additional',
    'linkedin', 'referees'
foreach ($name in $names) {
    Copy-IfMissing "templates/resources/$name.md" "resources/$name.md"
}
Copy-IfMissing 'templates/resources/interview_progress.md' 'resources/interview/progress.md'
Copy-IfMissing 'templates/INDEX.md' 'INDEX.md'
foreach ($name in 'resources', 'master', 'applications') {
    Copy-IfMissing "templates/readmes/$name.md" "$name/README.md"
}

Write-Output ''
Write-Output 'Setup is complete. Next, open INTERVIEW.md.'
