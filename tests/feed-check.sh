#!/usr/bin/env bash
# Audio smoke test: an episode with audio front matter gets exactly one player, an episode
# without gets none, and a podcast feed (static/podcast.xml, written by the release tool)
# parses as XML when present. Builds a throwaway copy; never touches public/.
set -euo pipefail
site="$(cd "$(dirname "$0")/.." && pwd)"
hugo="$(command -v hugo || echo /snap/bin/hugo)"
# inside the site folder: snap-packaged Hugo cannot read /tmp
smoke="$(mktemp -d "$site/.smoke.XXXXXX")"
trap 'rm -rf "$smoke"' EXIT
tar -C "$site" --exclude=.git --exclude=public --exclude=.env --exclude='./.smoke.*' -cf - . | tar -C "$smoke" -xf -
mkdir -p "$smoke/content/episodes"
cp "$site/tests/feed-fixture.md" "$smoke/content/episodes/episode-99.md"
cp "$site/tests/audio-fixture.md" "$smoke/content/episodes/episode-98.md"
"$hugo" --source "$smoke" --destination "$smoke/public" --quiet
with="$smoke/public/episodes/episode-98/index.html"
without="$smoke/public/episodes/episode-99/index.html"
fail() { echo "FAIL $*"; exit 1; }
[ "$(grep -o '<audio' "$with" | wc -l)" -eq 1 ] || fail "episode with audio should have one player"
grep -q 'src="/audio/episode-98.mp3"' "$with" || fail "player should point at the episode MP3"
[ "$(grep -o '<audio' "$without" | wc -l)" -eq 0 ] || fail "episode without audio should have no player"
for page in "$with" "$without" "$smoke/public/index.html"; do
  grep -q 'href="/podcast.xml"' "$page" || fail "$page should link the podcast feed"
  grep -q 'href="https://bsky.app/profile/allmypersonas.com"' "$page" || fail "$page should link the show on Bluesky"
done
if [ -f "$site/static/podcast.xml" ]; then
  python3 -c "import sys, xml.dom.minidom; xml.dom.minidom.parse(sys.argv[1])" "$site/static/podcast.xml" \
    || fail "static/podcast.xml does not parse"
fi
python3 - "$smoke/public/index.xml" <<'PY' || fail "index.xml should carry a summary and links, not the full episode"
import sys, xml.dom.minidom
doc = xml.dom.minidom.parse(sys.argv[1])
for item in doc.getElementsByTagName("item"):
    body = item.getElementsByTagName("content:encoded")[0].firstChild.data
    assert "Read the full episode" in body, body[:200]
    assert len(body) < 1500, len(body)
PY
echo PASS
