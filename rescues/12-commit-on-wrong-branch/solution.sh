git switch -q bugfix
git cherry-pick main >/dev/null
git switch -q main
git reset -q --keep HEAD~1
