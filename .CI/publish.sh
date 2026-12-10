#!/bin/bash
# Publish a built specification to a checkout of modelica/specification.modelica.org.
#
# Usage: .CI/publish.sh <site-checkout> <build-dir> <dest-subdir> [<landing-page.html>]
#
#   <site-checkout>      git checkout of modelica/specification.modelica.org with push access
#   <build-dir>          directory with the built files (*.html, *.css, MLS.pdf, media/, css/)
#   <dest-subdir>        directory on the site, e.g. master, maint/3.7 or a tag name;
#                        its previous contents are replaced
#   <landing-page.html>  optional; copied to the site root as index.html
#
# The site repository is kept at a single commit ("Initial commit") which is
# amended and force-pushed, as the Jenkins job did. Builds of different branches
# may publish at the same time, so the push uses --force-with-lease and retries
# from a fresh fetch if another build pushed in between.
set -euo pipefail

if [ $# -lt 3 ] || [ $# -gt 4 ]; then
  echo "Usage: $0 <site-checkout> <build-dir> <dest-subdir> [<landing-page.html>]" >&2
  exit 2
fi

site=$1
build=$(realpath "$2")
dest=$3
landing=${4:+$(realpath "$4")}

case "$dest" in
  ""|/*|*..*) echo "Refusing to publish to '$dest'" >&2; exit 2 ;;
esac

cd "$site"
git config user.name "Automatic Build"
git config user.email "noreply@modelica.org"

paths=("$dest")
[ -n "$landing" ] && paths+=(index.html)

for attempt in 1 2 3 4 5; do
  git fetch --depth=1 origin master
  base=$(git rev-parse FETCH_HEAD)
  git reset --hard "$base"

  rm -rf "./$dest"
  mkdir -p "./$dest"
  cp -a "$build"/. "./$dest/"
  [ -n "$landing" ] && cp "$landing" index.html

  git add -A -- "${paths[@]}"
  if git diff --cached --quiet "$base"; then
    echo "Nothing changed on the site."
    exit 0
  fi

  git commit --quiet --amend -m "Initial commit"
  if git push --force-with-lease=master:"$base" origin HEAD:master; then
    exit 0
  fi
  echo "Push rejected (attempt $attempt), retrying from a fresh fetch..." >&2
  sleep $((attempt * 10))
done

echo "Giving up after $attempt attempts." >&2
exit 1
