#!/bin/sh
# Creates the private workspace files from the blank templates.
# Safe to run again: it never overwrites a file that already exists.
set -eu
umask 077
cd "$(dirname "$0")"

copy_if_missing() {
    if [ -e "$2" ] || [ -L "$2" ]; then
        echo "kept     $2"
    else
        cp "$1" "$2"
        echo "created  $2"
    fi
}

mkdir -p resources/jobs resources/work_projects resources/personal_projects \
    resources/source_docs resources/interview master applications

for name in profile preferences skills certifications education additional linkedin referees; do
    copy_if_missing "templates/resources/$name.md" "resources/$name.md"
done
copy_if_missing templates/resources/interview_progress.md resources/interview/progress.md
copy_if_missing templates/INDEX.md INDEX.md
for name in resources master applications; do
    copy_if_missing "templates/readmes/$name.md" "$name/README.md"
done

echo
echo "Setup is complete. Next, open INTERVIEW.md."
