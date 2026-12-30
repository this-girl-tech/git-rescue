[ "$(git rev-list --count HEAD)" = 2 ] && [ "$(git log -1 --format=%s)" = "Add checkout" ] && grep -q "pls work" checkout.js
