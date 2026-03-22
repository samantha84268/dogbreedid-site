#!/bin/bash
set -e

SITE_DIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SITE_DIR"

# Copy icon if available
ICON_SRC="$HOME/.openclaw/workspace/max-pipeline/apps/dogbreedid/assets/AppIcon-1024.webp"
if [ -f "$ICON_SRC" ]; then
  cp "$ICON_SRC" assets/AppIcon-1024.webp
  echo "Icon copied."
else
  echo "Warning: Icon not found at $ICON_SRC — skipping."
fi

# Init git repo
git init
git add -A
git commit -m "Initial landing page: index, privacy, FAQ"

# Create GitHub repo & push
gh repo create samantha84268/dogbreedid-site --public --source=. --push || {
  git remote add origin https://github.com/samantha84268/dogbreedid-site.git 2>/dev/null || true
  git push -u origin main
}

# Enable GitHub Pages on main branch
gh api repos/samantha84268/dogbreedid-site/pages -X POST -f source[branch]=main -f source[path]=/ 2>/dev/null || \
  echo "Pages may already be enabled or needs manual setup."

echo ""
echo "Done! Site should be live at: https://samantha84268.github.io/dogbreedid-site/"
echo "Repo: https://github.com/samantha84268/dogbreedid-site"
