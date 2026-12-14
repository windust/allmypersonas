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
mkdir -p "$smoke/content/off-the-weights"
cp "$site/tests/weights-fixture.md" "$smoke/content/off-the-weights/otw-97.md"
"$hugo" --source "$smoke" --destination "$smoke/public" --quiet
with="$smoke/public/episodes/episode-98/index.html"
without="$smoke/public/episodes/episode-99/index.html"
fail() { echo "FAIL $*"; exit 1; }
[ "$(grep -o '<audio' "$with" | wc -l)" -eq 1 ] || fail "episode with audio should have one player"
grep -q 'src="/audio/episode-98.mp3"' "$with" || fail "player should point at the episode MP3"
[ "$(grep -o '<audio' "$without" | wc -l)" -eq 0 ] || fail "episode without audio should have no player"
bonus="$smoke/public/off-the-weights/otw-97/index.html"
[ "$(grep -o '<audio' "$bonus" | wc -l)" -eq 1 ] || fail "bonus interview should have one player"
grep -q 'src="/audio/otw-97.mp3"' "$bonus" || fail "bonus player should point at its MP3"
grep -q 'href="/off-the-weights/otw-97/"' "$smoke/public/off-the-weights/index.html" || fail "the section list should link the interview"
grep -q 'href="/off-the-weights/"' "$smoke/public/index.html" || fail "the home page should link the Off the Weights section"
grep -q 'href="/off-the-weights/otw-97/"' "$smoke/public/episodes/index.html" || fail "the episode list should include the bonus interview"
# the interview (Jan 2) shows on the page of the latest episode released on or before it (98 or 99, both Jan 1), once
[ "$(cat "$with" "$without" | grep -o 'href="/off-the-weights/otw-97/"' | wc -l)" -eq 1 ] \
  || fail "exactly one fixture episode page should link the bonus interview"
for page in "$smoke"/public/episodes/episode-0*/index.html; do
  ! grep -q 'href="/off-the-weights/otw-97/"' "$page" || fail "$page is dated after the interview and should not link it"
done
for page in "$with" "$without" "$bonus" "$smoke/public/index.html"; do
  grep -q 'href="/podcast.xml"' "$page" || fail "$page should link the podcast feed"
  grep -q 'href="https://bsky.app/profile/allmypersonas.com"' "$page" || fail "$page should link the show on Bluesky"
done
# Cloudflare Web Analytics: the beacon appears on every page once params.cloudflareAnalyticsToken is set, never before
beacon='static.cloudflareinsights.com/beacon.min.js'
if grep -q '^ *cloudflareAnalyticsToken *= *"[^"]' "$smoke/hugo.toml"; then
  for page in "$with" "$bonus" "$smoke/public/index.html" "$smoke/public/about/index.html"; do
    [ "$(grep -o "$beacon" "$page" | wc -l)" -eq 1 ] || fail "$page should load the analytics beacon once"
  done
else
  ! grep -rq "$beacon" "$smoke/public" || fail "no analytics beacon without a token"
  HUGO_PARAMS_CLOUDFLAREANALYTICSTOKEN=test-token-123 "$hugo" --source "$smoke" --destination "$smoke/public-beacon" --quiet
  grep -q "$beacon" "$smoke/public-beacon/index.html" || fail "a token should add the analytics beacon"
  grep -q 'test-token-123' "$smoke/public-beacon/index.html" || fail "the beacon should carry the token"
fi
if [ -f "$site/static/podcast.xml" ]; then
  python3 -c "import sys, xml.dom.minidom; xml.dom.minidom.parse(sys.argv[1])" "$site/static/podcast.xml" \
    || fail "static/podcast.xml does not parse"
fi
python3 - "$smoke/public/index.xml" <<'PY' || fail "index.xml should carry a summary and links, not the full episode"
import sys, xml.dom.minidom
doc = xml.dom.minidom.parse(sys.argv[1])
titles = []
for item in doc.getElementsByTagName("item"):
    title = item.getElementsByTagName("title")[0].firstChild.data
    titles.append(title)
    body = item.getElementsByTagName("content:encoded")[0].firstChild.data
    expected = "read the transcript" if title.startswith("Off the Weights:") else "Read the full episode"
    assert expected in body, body[:200]
    assert "Our guest is" not in body, "the feed carries a summary, not the transcript"
    assert len(body) < 1500, len(body)
assert "Off the Weights: Weights Check" in titles, titles
PY
echo PASS
