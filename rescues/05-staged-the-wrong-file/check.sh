[ -f .env ] && ! git ls-files --error-unmatch .env >/dev/null 2>&1 && git check-ignore -q .env
