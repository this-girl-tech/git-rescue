for m in "fix" "fix again" "pls work"; do echo "$m" >> checkout.js; git add .; git commit -qm "$m"; done
