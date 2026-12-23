echo "three hours of work" > feature.js
git add .
git commit -qm "Finish feature"
git reset -q --hard HEAD~1
