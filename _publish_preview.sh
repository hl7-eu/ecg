#!/bin/bash
# Publish the locally built IG (output/) to a PUBLIC GitHub Pages site,
# keeping this source repository private.
#
#   Site:  https://gcangioli.github.io/hl7eu-ecg-preview/
#   Repo:  https://github.com/gcangioli/hl7eu-ecg-preview  (public, built site only)
#
# Usage (Git Bash, from the root of this repository, after a successful build):
#   ./_publish_preview.sh
#
# Requires: git and the GitHub CLI (gh), logged in as gcangioli.

set -e

OWNER="gcangioli"
REPO="hl7eu-ecg-preview"
SRC_DIR="$(cd "$(dirname "$0")" && pwd)"
OUTPUT_DIR="$SRC_DIR/output"
WORK_DIR="$SRC_DIR/../$REPO"   # local clone of the public repo, next to this one

if [ ! -f "$OUTPUT_DIR/index.html" ]; then
  echo "ERROR: $OUTPUT_DIR/index.html not found. Build the IG first (_build.bat or _build.sh)." >&2
  exit 1
fi

# 1. Create the public repository on the first run
if ! gh repo view "$OWNER/$REPO" > /dev/null 2>&1; then
  echo "Creating public repository $OWNER/$REPO ..."
  gh repo create "$OWNER/$REPO" --public \
    --description "Rendered preview of the HL7 Europe ECG Report FHIR IG - Proof of Concept, not an HL7 Europe product"
fi

# 2. Get a local clone of it
if [ ! -d "$WORK_DIR/.git" ]; then
  git clone "https://github.com/$OWNER/$REPO.git" "$WORK_DIR"
fi
cd "$WORK_DIR"
if git rev-parse --verify -q HEAD > /dev/null; then
  git checkout -q main && git pull -q --ff-only
else
  git symbolic-ref HEAD refs/heads/main   # empty repository: start the main branch
fi

# 3. Replace its content with the current build
find . -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf {} +
cp -r "$OUTPUT_DIR"/. .
touch .nojekyll    # serve the files as they are, without Jekyll processing
cat > README.md <<EOF
# HL7 Europe ECG Report FHIR IG - Preview

**Proof of Concept, created for exemplification purposes. This is not an HL7 Europe product.**

This repository contains only the rendered Implementation Guide, published at
https://$OWNER.github.io/$REPO/

The content is derived from the "An ECG Standard for the European Health Data Space"
Working Draft v0.6, produced by the ESC Task Force.
EOF

# 4. Commit and push
SRC_COMMIT="$(git -C "$SRC_DIR" rev-parse --short HEAD 2>/dev/null || echo unknown)"
git add -A
if git diff --cached --quiet; then
  echo "No changes to publish."
else
  git commit -q -m "Publish IG preview (source commit $SRC_COMMIT)"
  git push -u origin main
fi

# 5. Enable GitHub Pages (main branch, root folder) on the first run
if ! gh api "repos/$OWNER/$REPO/pages" > /dev/null 2>&1; then
  echo "Enabling GitHub Pages ..."
  gh api -X POST "repos/$OWNER/$REPO/pages" -f "source[branch]=main" -f "source[path]=/" > /dev/null
fi

echo "Done. The site will be available in a few minutes at https://$OWNER.github.io/$REPO/"
