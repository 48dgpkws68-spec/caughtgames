#!/bin/zsh
# Headless rooktest van alle pagina's: screenshots desktop + mobiel en console-fouten.
# Gebruikt een losse Chrome-instantie (eigen profiel), raakt de Chrome-routines niet.
cd "${0:A:h}/.."
OUT=".routine/shots/$(date +%Y-%m-%d)"; mkdir -p "$OUT"
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
PROF=$(mktemp -d)
PORT=$(python3 -c "import socket;s=socket.socket();s.bind(('',0));print(s.getsockname()[1])")
# serveer vanuit een kopie buiten iCloud: dataless bestanden lieten de lokale server haperen (9 nov, FOUT-en zonder echte fout)
SRC=$(mktemp -d)
rsync -a --exclude .git --exclude .routine/shots ./ "$SRC/"
python3 -m http.server $PORT --bind 127.0.0.1 --directory "$SRC" >/dev/null 2>&1 & SRV=$!
sleep 1
FAIL=0
for p in index battles peek sonar sneak goose freeze wobble skyline passit lastreel squish sonar3d; do
  code=$(curl -s -o /dev/null -w "%{http_code}" "http://127.0.0.1:$PORT/$p.html")
  [ "$code" != 200 ] && { echo "FOUT $p: HTTP $code"; FAIL=1; continue; }
  SIZES=("1440,900:desk" "390,844:mob" "360,780:mob360")
  # games met how-to-dialoog: extra 360px-shot zonder dialoog, zodat bord en knoppen zelf te beoordelen zijn
  grep -q "localStorage.getItem('$p-how')" "$p.html" && SIZES+=("360,780:play360")
  for size in $SIZES; do
    wh=${size%%:*}; tag=${size##*:}
    URL="http://127.0.0.1:$PORT/$p.html"
    # smaller dan 500px kan headless Chrome niet: render dan in een iframe met de echte breedte
    [ "$tag" != desk ] && URL="http://127.0.0.1:$PORT/.routine/frame.html?p=$p&w=${wh%%,*}&h=${wh##*,}"
    [ "$tag" = play360 ] && URL="$URL&nohow=1"
    for try in 1 2 3; do
      rm -rf "$PROF"; mkdir -p "$PROF"; rm -f "$OUT/$p-$tag.png"
      # virtuele tijd kan vastlopen op pagina's met meerdere game-iframes; derde poging met echte tijd
      TIME="--virtual-time-budget=6000"; [ $try = 3 ] && TIME="--timeout=12000"
      "$CHROME" --headless=new --user-data-dir="$PROF" --use-angle=swiftshader --enable-unsafe-swiftshader --hide-scrollbars \
        --window-size=$wh $TIME --enable-logging=stderr --v=0 \
        --screenshot="$OUT/$p-$tag.png" "$URL" 2> "$OUT/$p-$tag.log" >/dev/null &
      CPID=$!
      # waakhond: headless Chrome blijft soms hangen (WebGL in iframes); na 90s afschieten en opnieuw (max 3x)
      for i in {1..90}; do kill -0 $CPID 2>/dev/null || break; sleep 1; done
      if kill -0 $CPID 2>/dev/null; then pkill -P $CPID 2>/dev/null; kill $CPID 2>/dev/null; sleep 1; fi
      # CDN-hapering (jsDelivr three.js, 29 dec) geeft "Failed to fetch dynamically imported module": opnieuw proberen; blijft hij, dan telt hij als fout
      [ -s "$OUT/$p-$tag.png" ] && ! grep -q "Failed to fetch dynamically imported module" "$OUT/$p-$tag.log" && break
    done
    [ -s "$OUT/$p-$tag.png" ] || { echo "FOUT $p ($tag): geen screenshot (Chrome hing of crashte)"; FAIL=1; continue; }
    errs=$(grep -E "CONSOLE.*(Error|Uncaught)|Failed to load" "$OUT/$p-$tag.log" | grep -v favicon)
    if [ -n "$errs" ]; then echo "FOUT $p ($tag):"; echo "$errs" | head -5; FAIL=1; else echo "ok   $p ($tag)"; fi
  done
  # DOM-inhoud na 6s (live-feed, tellers): zichtbare tekst mag geen undefined/NaN/[object Object] bevatten
  # onder hoge load faalt de dump soms (lege uitvoer): tot 2 pogingen
  for try in 1 2; do
    rm -rf "$PROF"; mkdir -p "$PROF"
    "$CHROME" --headless=new --user-data-dir="$PROF" --use-angle=swiftshader --enable-unsafe-swiftshader --window-size=1440,900 \
      --virtual-time-budget=6000 --dump-dom "http://127.0.0.1:$PORT/$p.html" > "$OUT/$p-dom.html" 2>/dev/null &
    CPID=$!; for i in {1..90}; do kill -0 $CPID 2>/dev/null || break; sleep 1; done
    if kill -0 $CPID 2>/dev/null; then pkill -P $CPID 2>/dev/null; kill $CPID 2>/dev/null; sleep 1; fi
    [ -s "$OUT/$p-dom.html" ] && break
  done
  if [ ! -s "$OUT/$p-dom.html" ]; then echo "FOUT $p (dom): geen DOM-dump"; FAIL=1; continue; fi
  bad=$(python3 -c "import re,sys;t=open(sys.argv[1],encoding='utf-8',errors='replace').read();t=re.sub(r'(?is)<(script|style|template)\b.*?</\1>','',t);t=re.sub(r'<[^>]+>',' ',t);print('\n'.join(sorted(set(m.group(0) for m in re.finditer(r'.{0,40}\b(undefined|NaN|\[object Object\])\b.{0,20}',t)))))" "$OUT/$p-dom.html")
  if [ -n "$bad" ]; then echo "FOUT $p (dom):"; echo "$bad" | head -5; FAIL=1; else echo "ok   $p (dom)"; fi
  # merkregel: het kindermerk (GLORPZ / TANKED / 1v1battles.com) en merken van andere uitgevers nooit op caughtgames.com
  # (tekst, links en alt-teksten; scripts tellen niet mee, de bezoekersteller op play.caughtgames.com/nv.js is een script)
  brand=$(python3 -c "import re,sys;t=open(sys.argv[1],encoding='utf-8',errors='replace').read();t=re.sub(r'(?is)<(script|style|template)\b.*?</\1>','',t);print(' '.join(sorted(set(m.group(0) for m in re.finditer(r'(?i)glorpz|\btanked\b|1v1battles\.com|clash\s*royale|supercell|fortnite|brawl\s*stars',t)))))" "$OUT/$p-dom.html")
  if [ -n "$brand" ]; then echo "FOUT $p (merk): $brand"; FAIL=1; else echo "ok   $p (merk)"; fi
done
# Vault-skin van PEEK! (#play-vault): screenshot + console + DOM, zelfde controles
rm -rf "$PROF"; mkdir -p "$PROF"; rm -f "$OUT/vault-desk.png"
"$CHROME" --headless=new --user-data-dir="$PROF" --use-angle=swiftshader --enable-unsafe-swiftshader --hide-scrollbars --window-size=1440,900 \
  --virtual-time-budget=6000 --enable-logging=stderr --v=0 --screenshot="$OUT/vault-desk.png" "http://127.0.0.1:$PORT/peek.html#play-vault" 2> "$OUT/vault-desk.log" >/dev/null &
CPID=$!; for i in {1..90}; do kill -0 $CPID 2>/dev/null || break; sleep 1; done
if kill -0 $CPID 2>/dev/null; then pkill -P $CPID 2>/dev/null; kill $CPID 2>/dev/null; sleep 1; fi
errs=$(grep -E "CONSOLE.*(Error|Uncaught)|Failed to load" "$OUT/vault-desk.log" 2>/dev/null | grep -v favicon)
if [ ! -s "$OUT/vault-desk.png" ]; then echo "FOUT vault (desk): geen screenshot"; FAIL=1
elif [ -n "$errs" ]; then echo "FOUT vault (desk):"; echo "$errs" | head -5; FAIL=1; else echo "ok   vault (desk)"; fi
# Vault-skin op 360px (via frame.html, net als de andere mobiele screenshots)
rm -rf "$PROF"; mkdir -p "$PROF"; rm -f "$OUT/vault-mob360.png"
"$CHROME" --headless=new --user-data-dir="$PROF" --use-angle=swiftshader --enable-unsafe-swiftshader --hide-scrollbars --window-size=360,780 \
  --virtual-time-budget=6000 --enable-logging=stderr --v=0 --screenshot="$OUT/vault-mob360.png" "http://127.0.0.1:$PORT/.routine/frame.html?p=peek&w=360&h=780&hash=play-vault" 2> "$OUT/vault-mob360.log" >/dev/null &
CPID=$!; for i in {1..90}; do kill -0 $CPID 2>/dev/null || break; sleep 1; done
if kill -0 $CPID 2>/dev/null; then pkill -P $CPID 2>/dev/null; kill $CPID 2>/dev/null; sleep 1; fi
errs=$(grep -E "CONSOLE.*(Error|Uncaught)|Failed to load" "$OUT/vault-mob360.log" 2>/dev/null | grep -v favicon)
if [ ! -s "$OUT/vault-mob360.png" ]; then echo "FOUT vault (mob360): geen screenshot"; FAIL=1
elif [ -n "$errs" ]; then echo "FOUT vault (mob360):"; echo "$errs" | head -5; FAIL=1; else echo "ok   vault (mob360)"; fi
for try in 1 2; do
  rm -rf "$PROF"; mkdir -p "$PROF"
  "$CHROME" --headless=new --user-data-dir="$PROF" --use-angle=swiftshader --enable-unsafe-swiftshader --window-size=1440,900 \
    --virtual-time-budget=6000 --dump-dom "http://127.0.0.1:$PORT/peek.html#play-vault" > "$OUT/vault-dom.html" 2>/dev/null &
  CPID=$!; for i in {1..90}; do kill -0 $CPID 2>/dev/null || break; sleep 1; done
  if kill -0 $CPID 2>/dev/null; then pkill -P $CPID 2>/dev/null; kill $CPID 2>/dev/null; sleep 1; fi
  [ -s "$OUT/vault-dom.html" ] && break
done
if [ ! -s "$OUT/vault-dom.html" ]; then echo "FOUT vault (dom): geen DOM-dump"; FAIL=1
else
  bad=$(python3 -c "import re,sys;t=open(sys.argv[1],encoding='utf-8',errors='replace').read();t=re.sub(r'(?is)<(script|style|template)\b.*?</\1>','',t);t=re.sub(r'<[^>]+>',' ',t);print('\n'.join(sorted(set(m.group(0) for m in re.finditer(r'.{0,40}\b(undefined|NaN|\[object Object\])\b.{0,20}',t)))))" "$OUT/vault-dom.html")
  grep -q "<title>Vault Heist" "$OUT/vault-dom.html" || bad="Vault-skin niet actief"
  if [ -n "$bad" ]; then echo "FOUT vault (dom):"; echo "$bad" | head -5; FAIL=1; else echo "ok   vault (dom)"; fi
fi
# Index zonder WebGL (GPU geblokkeerd/VM/bedrijfslaptop): geen console-fouten en de verifier moet nog werken
for try in 1 2; do
  rm -rf "$PROF"; mkdir -p "$PROF"
  "$CHROME" --headless=new --user-data-dir="$PROF" --disable-gpu --disable-webgl --disable-3d-apis --window-size=1440,900 \
    --virtual-time-budget=6000 --enable-logging=stderr --v=0 --dump-dom "http://127.0.0.1:$PORT/index.html?seed=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa&client=c&nonce=1#fair" > "$OUT/index-nogl-dom.html" 2> "$OUT/index-nogl.log" &
  CPID=$!; for i in {1..90}; do kill -0 $CPID 2>/dev/null || break; sleep 1; done
  if kill -0 $CPID 2>/dev/null; then pkill -P $CPID 2>/dev/null; kill $CPID 2>/dev/null; sleep 1; fi
  [ -s "$OUT/index-nogl-dom.html" ] && break
done
errs=$(grep -E "CONSOLE.*(Uncaught)|Failed to load" "$OUT/index-nogl.log" 2>/dev/null | grep -v favicon)
if [ ! -s "$OUT/index-nogl-dom.html" ]; then echo "FOUT index (zonder WebGL): geen DOM-dump"; FAIL=1
elif [ -n "$errs" ]; then echo "FOUT index (zonder WebGL):"; echo "$errs" | head -5; FAIL=1; elif ! grep -q 'id="fRes"[^>]*>2.08×<' "$OUT/index-nogl-dom.html"; then echo "FOUT index (zonder WebGL): verifier rekent niet (2.08× verwacht)"; FAIL=1
else echo "ok   index (zonder WebGL)"; fi
# Toetsentest (.routine/keys.html): Ctrl/Cmd/Alt-sneltoetsen en Space/Enter op een link of knop starten niets, gewone toets wel
for p in peek sonar sneak goose freeze wobble skyline passit lastreel squish sonar3d; do
  rm -rf "$PROF"; mkdir -p "$PROF"; rm -f "$OUT/$p-keys.html"
  "$CHROME" --headless=new --user-data-dir="$PROF" --use-angle=swiftshader --enable-unsafe-swiftshader --window-size=1300,900 \
    --virtual-time-budget=60000 --dump-dom "http://127.0.0.1:$PORT/.routine/keys.html?p=$p" > "$OUT/$p-keys.html" 2>/dev/null &
  CPID=$!; for i in {1..180}; do kill -0 $CPID 2>/dev/null || break; sleep 1; done
  if kill -0 $CPID 2>/dev/null; then pkill -P $CPID 2>/dev/null; kill $CPID 2>/dev/null; sleep 1; fi
  res=$(python3 -c "import re,sys,html;t=open(sys.argv[1],encoding='utf-8',errors='replace').read();m=re.search(r'<pre id=\"res\">(.*?)</pre>',t,re.S);print(html.unescape(m.group(1)) if m else '')" "$OUT/$p-keys.html")
  if ! echo "$res" | grep -q '^klaar'; then echo "FOUT $p (toetsen): test liep niet af"; FAIL=1
  elif echo "$res" | grep -q '^FOUT'; then echo "FOUT $p (toetsen):"; echo "$res" | grep '^FOUT' | head -5; FAIL=1; else echo "ok   $p (toetsen)"; fi
done
# Verifiertest (.routine/replay.html): speelt 3 SONAR-duiken en laat de homepage-verifier de uitbetaling per tegel narekenen
rm -rf "$PROF"; mkdir -p "$PROF"; rm -f "$OUT/sonar-replay.html"
"$CHROME" --headless=new --user-data-dir="$PROF" --use-angle=swiftshader --enable-unsafe-swiftshader --window-size=1300,900 \
  --virtual-time-budget=60000 --dump-dom "http://127.0.0.1:$PORT/.routine/replay.html?p=sonar&n=3" > "$OUT/sonar-replay.html" 2>/dev/null &
CPID=$!; for i in {1..300}; do kill -0 $CPID 2>/dev/null || break; sleep 1; done
if kill -0 $CPID 2>/dev/null; then pkill -P $CPID 2>/dev/null; kill $CPID 2>/dev/null; sleep 1; fi
res=$(python3 -c "import re,sys,html;t=open(sys.argv[1],encoding='utf-8',errors='replace').read();m=re.search(r'<pre id=\"res\">(.*?)</pre>',t,re.S);print(html.unescape(m.group(1)) if m else '')" "$OUT/sonar-replay.html")
if ! echo "$res" | grep -q '^klaar'; then echo "FOUT sonar (verifier): test liep niet af"; FAIL=1
elif echo "$res" | grep -q '^FOUT'; then echo "FOUT sonar (verifier):"; echo "$res" | grep '^FOUT' | head -5; FAIL=1; else echo "ok   sonar (verifier)"; fi
kill $SRV; rm -rf "$PROF" "$SRC"
echo "Screenshots: $OUT"
exit $FAIL
