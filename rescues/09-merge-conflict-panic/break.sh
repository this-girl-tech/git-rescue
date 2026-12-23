echo "blue" > color.txt
git add .
git commit -qm "Use blue"
git switch -q -c redesign
echo "red" > color.txt
git commit -qam "Use red"
git switch -q main
echo "green" > color.txt
git commit -qam "Use green"
git merge redesign >/dev/null 2>&1 || true
