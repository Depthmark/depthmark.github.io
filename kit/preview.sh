#!/bin/sh
# Serves the main site and the docs of projects that use the kit together, at
# the paths they will have once published.
# Usage: kit/preview.sh [root of a project's repository]...
set -eu
kit=$(cd "$(dirname "$0")" && pwd)
url=http://localhost:1414/

if pid=$(lsof -tnP -iTCP:1414 -sTCP:LISTEN); then
  echo "Port 1414 is already in use, probably by an earlier preview: open $url to see." >&2
  echo "To stop it, run: kill $pid" >&2
  exit 1
fi

out=$(mktemp -d)
trap 'rm -rf "$out"' EXIT INT TERM

hugo --quiet --source "$kit/../docs" --baseURL "$url" --destination "$out"

# No kit there yet, so its links go to the published docs.
for page in get-started fr/get-started; do
  mkdir -p "$out/repositories-settings/$page"
  echo "<meta http-equiv=\"refresh\" content=\"0;url=https://depthmark.github.io/repositories-settings/$page/\">" \
    > "$out/repositories-settings/$page/index.html"
done

for repo; do
  name=$(sed -n 's/^  project: //p' "$repo/docs/hugo.yaml")
  [ -n "$name" ] || { echo "$repo/docs/hugo.yaml sets no params.project" >&2; exit 1; }
  HUGO_PARAMS_HUB=$url \
  HUGO_MODULE_REPLACEMENTS="github.com/Depthmark/depthmark.github.io/kit -> $kit" \
    hugo --quiet --source "$repo/docs" --baseURL "$url$name/" --destination "$out/$name"
done

echo "Open $url (Ctrl+C stops it)"
python3 -m http.server 1414 --bind 127.0.0.1 --directory "$out"
