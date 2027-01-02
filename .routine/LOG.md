# Logboek nachtrondes

## 2026-10-18
- Gevonden: rooktest hing op index mobiel (headless Chrome bleef eindeloos draaien); mobiele screenshots waren schijnbaar rechts afgesneden omdat headless Chrome minimaal 500px breed rendert (backlogpunt "Glass loopt buiten beeld" was deels een meetfout); Glass-paneel kon op echte smalle schermen toch niet krimpen (grid zonder minmax); leeg geschiedenisbolletje rechtsboven in Glass; peek.html zonder hash stond in het Nederlands met NL-getalnotatie (1.000,00) op een Engelse site.
- Gedaan: check.sh met waakhond (90s), vers profiel per render, 3 pogingen (derde met echte tijd) en echte 390/360px viewport via .routine/frame.html; nu ook 360px getest.
- Gedaan: Glass Ascent mobiel: panel-kolommen minmax(0,1fr), compacter onder 380px, statusmelding boven het paneel i.p.v. eroverheen (met aria-live), leeg geschiedenisvak verborgen.
- Gedaan: PEEK! standaard Engels (Nederlands alleen via #nl) en getallen in en-US notatie bij Engels.
- Idee voor later: SONAR-uitlegvenster iets lager op 360px; og:image per game; spanning boven 10x in PEEK!.
- Voor Nick: niets

## 2026-10-19
- Gevonden: SONAR-uitlegvenster raakte op 360px de "Caught Games"-knop; SONAR-bord alleen met muis/touch te spelen (canvas zonder toetsenbord); en-dash als lege score in de SONAR-debrief; index-navigatie brak op ~1200px breed ("CAUGHT GAMES" en "Book a demo" over twee regels); PEEK! had Nederlandse aria-labels en een kaal "…" als lege geschiedenis op de Engelse pagina; game-pagina's hadden geen og-tags (peek en glass ook geen meta description, glass-titel zonder merknaam); og:image op index was webp (LinkedIn toont dat niet goed).
- Gedaan: SONAR uitlegvenster op telefoons lager en scrollbaar, raakt de terugknop niet meer.
- Gedaan: SONAR met toetsenbord speelbaar: pijltjes bewegen een cursor, Enter duikt (of pingt), spatie cast uit; schermlezer krijgt tegelstatus en toasts via aria-live; uitlegvenster is een echte dialoog met focus op de startknop. Headless getest (cursor, duik, inzet afgeschreven), testpagina weer verwijderd.
- Gedaan: og:image (1200x630 jpg, screenshot van de echte game), og/twitter-tags, canonical en description voor peek, glass en sonar; index og:image nu jpg. Waarom: casino-eigenaren delen links via LinkedIn/WhatsApp.
- Gedaan: index-nav toont tussen 1180 en 1360px 7 links en breekt niet meer; PEEK! labels Engels (NL via #nl), lege geschiedenis "No rounds yet"; en-dash in SONAR vervangen door middot.
- Idee voor later: spanning boven 10x in PEEK!/Vault; toegankelijkheid PEEK! en Glass; art/*.webp kleiner.
- Voor Nick: niets

## 2026-10-20
- Gevonden: rooktest volledig ok (12/12), geen console-fouten; peek.html zonder hash toonde de hele pitch (KPI's, rekenmodel, simulatie, waarom spelers blijven) nog in het Nederlands op de Engelse site; ongebruikte variabele q in SONAR-debrief.
- Gedaan: PEEK! en Vault Heist krijgen mijlpalen bij 10x, 25x, 50x, 100x ... 5.000x: oplopend akkoord (hoger per mijlpaal), gouden flits, muntenregen en een "25×!"-stempel onder de multiplier, plus een glans die vanaf 25x over de multiplier trekt (uit bij reduced motion). Waarom: spanning bleef boven 10x gelijk omdat de intensiteit al rond 25x maximaal was. Headless getest met geforceerde ronde, testpagina verwijderd. RTP ongewijzigd.
- Gedaan: pitch op peek.html in het Engels (cijfers gelijk aan de game sheet op index), Nederlandse versie blijft via #nl (template), simulatie-uitkomst tweetalig en aria-live.
- Gedaan: SONAR ongebruikte variabele q verwijderd. Backlogpunt webp-verkleinen geschrapt: art is al ~1 MB totaal op weergavemaat, herencoderen scheelt maar ~17% met extra kwaliteitsverlies.
- Idee voor later: mijlpalen ook in Glass Ascent; terugknop op kale peek.html; mijlpalen aankondigen voor schermlezers.
- Voor Nick: niets

## 2026-10-20 (handmatige eindcheck, dagsessie)
- Gedaan: claims eerlijk gemaakt voor studio-partners: "certified math core" weg (nog niets gecertificeerd), 4 titels i.p.v. 3, integratie/compliance-teksten als ontwerp i.p.v. bestaand product, nep-subdomein verify.caughtgames.com weg.
- Gedaan: formulier toont geen valse "Thanks" meer als FormSubmit niet geactiveerd is (success "false"), knop blokkeert dubbel verzenden, fallback mailto nick@4neon.nl; optie "Publishing or distribution partner".
- Gedaan: PEEK!, Vault Heist en Glass betalen altijd uit bij 10.000x; leeg speelgeld wordt automatisch aangevuld (ook SONAR); Glass cash-knop toont exact uitbetaalbedrag; terugknop op kale peek.html; SONAR-tegel bij game sheets; 404.html.
- Voor Nick: FormSubmit activeren (nu nick@caughtgames.com).

## 2026-10-21
- Gevonden: rooktest volledig ok (9/9), geen console-fouten, screenshots netjes. Codecheck index: game sheet noemde "Instant bust (1.00×) 3.0%" terwijl de echte kans op een 1.00×-crash 3.96% is (de math lab op dezelfde pagina toonde al 3.96%); tegenstrijdig voor een casino-wiskundige. PEEK!: geen meldingen voor schermlezers bij rondestart, mijlpalen of crash; spatietoets kaapte ook gefocuste knoppen (bijv. Sound) en auto-repeat.
- Gedaan: game sheet PEEK!/Vault instant bust 3.96% (= 1 - 0.97/1.01, RTP ongewijzigd). Waarom: cijfers moeten onderling kloppen voor een operator.
- Gedaan: PEEK! toegankelijkheid: verborgen aria-live-regel meldt "Betting is open", "Round started", mijlpalen ("25× reached") en het einde van de ronde (NL via #nl); canvas role=img, geschiedenis als lijst; spatie start/cash alleen buiten knoppen/velden en zonder auto-repeat. Headless getest (melding verschijnt), geen testhooks achtergelaten.
- Idee voor later: aria-labels op inzetknoppen PEEK!; nav-link Vault Heist eigen doel; SONAR-uitlegvenster op 360px compacter (past nu net).
- Voor Nick: niets

## 2026-10-22
- Gevonden: rooktest volledig ok (9/9), geen console-fouten, screenshots netjes. Codecheck SONAR: dezelfde tegel twee keer pingen overschreef de eerste meting, waardoor de engine met minder informatie rekende dan de speler had (twee gelijke pings geven een veel scherpere kans dan de prijs aannam, dus uitbuitbaar boven de 97,5%); spatie cashte uit terwijl een knop (bijv. Sound) focus had, en reageerde op auto-repeat.
- Gedaan: SONAR weigert een tweede ping op dezelfde tegel ("Already pinged", geen kosten, teller gelijk). Waarom: payout moet altijd op alle info van de speler rekenen, RTP-plafond blijft gegarandeerd. Headless getest, testpagina verwijderd.
- Gedaan: SONAR spatie cash't alleen buiten knoppen/velden/links en zonder auto-repeat (zoals PEEK! sinds 21 okt). Headless getest.
- Gedaan: backlog: PEEK! inzetknoppen aria-labels ("Halve stake", "Stake 25", NL via #nl); nav-link Vault Heist op index gaat direct naar peek.html#play-vault.
- Idee voor later: bewezen mijnen tijdens het spel tonen in SONAR; SONAR-uitlegvenster 360px compacter; schermlezer-meldingen bij PEEK! mijlpalen op Vault-skin controleren.
- Voor Nick: niets

## 2026-10-24
- Gevonden: rooktest volledig ok (9/9), geen console-fouten, screenshots netjes. SONAR-uitlegvenster paste op 360px maar net (backlog).
- Gedaan: SONAR markeert tijdens de duik tegels die de cijfers als mijn bewijzen (rood gestippeld + "MINE", fade-in); duiken op zo'n tegel vraagt een tweede tik binnen 3s; pingen op een bewezen mijn of bewezen veilige tegel wordt geweigerd zonder kosten; schermlezer zegt "proven mine". Waarom: spelers gooiden geld weg aan pings en duiken die de info al uitsloot; payout rekende al met die info, RTP ongewijzigd. Headless getest met vaste mijnen, testpagina verwijderd.
- Gedaan: SONAR-uitlegvenster onder 380px compacter (kleinere kop, marges, cirkels). Waarom: meer lucht op kleine telefoons.
- Idee voor later: PEEK! codecheck; uitleg-zin over bewezen mijnen; bewezen veilige tegels ook subtiel tonen.
- Voor Nick: niets

## 2026-10-25
- Gevonden: rooktest volledig ok (9/9), geen console-fouten, screenshots netjes. Codecheck PEEK!: wie inzette en het tabblad ~2,5 min verborg, kreeg bij terugkomst altijd 10.000x uitbetaald (multiplier sprong naar het plafond en de max-win-uitbetaling liep vóór de crashcontrole), ook als de ronde op 1,09x had moeten crashen. Uitbuitbaar voor elke speler.
- Gedaan: PEEK!/Vault: multiplier wordt nooit hoger dan het crashpunt van de ronde en de 10.000x-uitbetaling geldt alleen als het crashpunt echt 10.000x is. Headless bewezen: oude code saldo 100.990 na tabblad-sprong, nieuwe code "Caught at 1.09x", saldo 990. RTP ongewijzigd (uitkomst blijft de seed). Testpagina's verwijderd.
- Gedaan: SONAR-uitlegvenster stap 2 noemt de rode MINE-markering voor bewezen mijnen (backlog). Past nog op 360px.
- Idee voor later: Glass dezelfde fix als het ooit terugkomt; 10.000x-bedragen op 360px; max-win-regel in game sheet.
- Voor Nick: niets

## 2026-10-26
- Gevonden: rooktest volledig ok (9/9), geen console-fouten, screenshots netjes. Codecheck index: de live cash-out-feed koos de game met games[i%4] terwijl er maar 3 games zijn, dus elk 4e bericht eindigde op "on undefined" (zichtbaar voor elke bezoeker in de marquee); SONAR-verliezen heetten "got CAUGHT at 1.27×", wat niet bij een mijnenspel past.
- Gedaan: feed gebruikt games[i%games.length] en verlies-tekst per game (PEEK! CAUGHT, Vault Heist BUSTED, SONAR "hit a MINE"). Headless DOM gecontroleerd via lokale server: geen "undefined" meer.
- Gedaan: game sheet regel "Max win payout: Always paid at 10,000× / 5,000×" (backlog). Waarom: operators vragen expliciet of max win gegarandeerd uitbetaald wordt.
- Gedaan: backlogpunt PEEK! 10.000x op 360px afgevinkt na codecheck: chips scrollen horizontaal (nowrap), naamkolom spelerslijst kapt af (minmax(0,1fr) + ellipsis), bedragen passen.
- Idee voor later: check.sh ook DOM-inhoud laten controleren; compactere max-teller hero op 360px; SONAR codecheck morgen.
- Voor Nick: niets

## 2026-10-27
- Gevonden: rooktest volledig ok (9/9), geen console-fouten, screenshots netjes. Codecheck SONAR: schermlezer hoorde na een duik alleen "% safe · ×" maar niet het sonargetal (de kern van het spel), en niets bij een mijntreffer, cash-out, max win of leeg gespeelde zee; Enter op het bord deed na een ronde niets, dus toetsenbordspelers moesten naar de Dive-knop tabben. Geen RTP- of uitbetalingsfouten gevonden.
- Gedaan: SONAR aria-live meldt nu "Sonar 2. 86.1% safe · ×1.132. Multiplier 1.13×" (plus aantal gratis geopende tegels bij een 0), "Mine hit. Lost 10.00" en "Cashed out at 3.20×. Won 32.00"; Enter na een ronde start een nieuw bord. Waarom: zonder het getal is het spel voor schermlezers onspeelbaar. Headless getest via toetsenbord-events, testpagina verwijderd. RTP ongewijzigd.
- Gedaan: check.sh dumpt per pagina de DOM na 6s en faalt bij "undefined", "NaN" of "[object Object]" in zichtbare tekst (scripts/styles/templates genegeerd). Waarom: de "on undefined"-fout van 26 okt was op screenshots niet te zien (backlog). Negatieftest bevestigd.
- Idee voor later: PEEK! toetsenbordflow na crash; SONAR samenvatting rond cursor; check.sh ook de Vault-skin (#play-vault) dumpen.
- Voor Nick: niets

## 2026-10-28
- Gevonden: rooktest volledig ok (12/12), geen console-fouten, screenshots netjes. Codecheck PEEK!: startRun() zette de seed van de lopende ronde al in "prev", dus "Verify previous round" tijdens een ronde verklapte het crashpunt van die ronde ("seed gives 11.63×"), waarna je precies daarvoor kon uitcashen. Uitbuitbaar en fout voor een provably-fair-demo.
- Gedaan: PEEK!/Vault houden de lopende ronde apart (cur) en geven de seed pas na de crash vrij (prev=cur). Headless bewezen: tijdens ronde 2 (echt 11.63×) toont Verify ronde 1 (1.02×), vóór de eerste crash "Play a round first". RTP ongewijzigd. Testpagina verwijderd.
- Gedaan: PEEK! Enter in het inzetveld zet in (stake typen + Enter), Space-flow na crash gecontroleerd en ok (backlog).
- Gedaan: index hero-teller toont boven 1.000× zonder decimalen (10,000× i.p.v. 10,000.00×), past ruim op 360px (backlog).
- Idee voor later: SONAR FAIR-paneel op dezelfde lek controleren; Vault-skin in check.sh; PEEK! auto cash-out-veld Enter-gedrag.
- Voor Nick: niets

## 2026-10-29
- Gevonden: rooktest volledig ok (12/12), geen console-fouten, screenshots netjes. Codecheck index: geen fouten; de seed-verifier rekent identiek aan PEEK! (2M trekkingen vergeleken). SONAR FAIR-paneel lekt niet (seed pas vrij na de duik, backlog), maar het paneel noemde de hash van de lopende duik "next dive seed hash", verwarrend voor wie wil controleren.
- Gedaan: SONAR FAIR-paneel toont tijdens een duik "this dive seed hash" en daarna weer "next dive". Waarom: een operator moet zien welke hash bij welke duik hoort. Headless getest.
- Gedaan: SONAR schermlezer vat na een flood-fill de randgetallen samen ("29 tiles opened free. Edge: 1 tile shows 1, 2 tiles show 2, 3 tiles show 3") (backlog). Headless getest met vaste mijnen, telling klopt, testpagina verwijderd. RTP ongewijzigd.
- Gedaan: check.sh controleert nu ook de Vault-skin (peek.html#play-vault): screenshot, console-fouten, DOM-dump en of de skin echt actief is (titel "Vault Heist") (backlog).
- Idee voor later: client seed in PEEK! FAIR-paneel tonen voor de verifier; Vault-skin op 360px in check.sh; PEEK! auto cash-out Enter.
- Voor Nick: niets

## 2026-10-30
- Gevonden: rooktest volledig ok (14/14), geen console-fouten, screenshots netjes. Codecheck SONAR: geen fouten in uitbetaling, ping-kans (80% eerlijk, gelijk aan de engine), seed-commit of toetsenbordflow. PEEK! Enter in het inzetveld annuleerde een al geplaatste inzet; het auto cash-out-veld reageerde niet op Enter en accepteerde waarden onder 1.01 die stilletjes niets deden.
- Gedaan: PEEK!/Vault FAIR-paneel toont nu ook de client seed ("seed … · client gluren-demo-client · nonce 1 · 1.71×") plus knop "Open in the verifier" die index.html?seed=&client=&nonce=&rtp=#fair vooraf invult; de verifier rekent nu met dezelfde RTP-double als het spel. Waarom: een operator kan een gespeelde ronde 1-op-1 narekenen (backlog). Headless bewezen: ronde 1.71× in PEEK!, verifier toont 1.71×, Python-HMAC idem. Standaard 97% ongewijzigd (100*0.97 == 97).
- Gedaan: PEEK! Enter in inzet- of auto cash-out-veld zet in, maar met een lopende inzet bevestigt Enter alleen (geen annuleren/uitcashen); auto cash-out wordt 0 of 1.01 tot 10.000 (backlog). Headless getest, testpagina's verwijderd.
- Gedaan: check.sh maakt ook een 360px-screenshot van de Vault-skin (frame.html kreeg ?hash=) (backlog). Rooktest nu 15/15.
- Idee voor later: SONAR-verifier voor mijnenlegging op index; check.sh testpagina-check op achtergebleven zz-bestanden.
- Voor Nick: niets

## 2026-10-31
- Gevonden: rooktest volledig ok (15/15), geen console-fouten, screenshots netjes. Codecheck vandaag op het SONAR fair-pad (layMines, seed-rotatie, nonce) en de index-verifier: geen fouten, maar de mijnenlegging was voor een operator niet na te rekenen op de site (backlog).
- Gedaan: verifier op index heeft nu een schakelaar PEEK! · Vault / SONAR; in SONAR-modus kies je het aantal mijnen en toont hij "MINES AT …" plus een 6x6-bord met de mijnen rood (tegels 0 t/m 35 genummerd zoals SONAR ze noemt). Bewezen: 1.500 willekeurige borden identiek tussen sonar.html, de verifier en Python-HMAC; URL-varianten headless getest; 360px-screenshot netjes. RTP ongewijzigd.
- Gedaan: SONAR FAIR-paneel toont na een duik "Open in the verifier" (index.html?game=sonar&seed=&client=&nonce=&mines=#fair), zodat een gespeelde duik 1-op-1 na te rekenen is, net als PEEK!.
- Idee voor later: pings in de SONAR-verifier; PEEK! codecheck; og-afbeelding SONAR met verifier-vermelding in game sheet.
- Voor Nick: niets

## 2026-11-01
- Gevonden: rooktest volledig ok (15/15), geen console-fouten, screenshots netjes. Codecheck PEEK!: uitbetaling, crashpunt, seed-vrijgave, auto cash-out en max win kloppen. Wel: de muziekplanner speelde na een haperende of verborgen tab alle gemiste stappen tegelijk af (klonten geluid uit een achtergrondtabblad), SONAR bleef zeegeruis spelen in een verborgen tabblad, en "Verified: …" bleef staan bij een nieuwere ronde. Bij het testen bleek ook: zonder WebGL (GPU geblokkeerd, VM, beveiligde bedrijfslaptop) gooit three.js een fout die het hele index-script stopt, dus verifier, rekenmodel en live feed werkten dan niet.
- Gedaan: index vangt een mislukte WebGL-start af (alleen de 3D-chips vallen weg). Waarom: juist compliance-mensen op dichtgetimmerde laptops moeten de verifier kunnen gebruiken. Headless met --disable-gpu bevestigd.
- Gedaan: SONAR-pings narekenbaar (backlog): SONAR bewaart welke tegel elke ping trof, het FAIR-paneel en "Open in the verifier" (&pings=0w,2c) geven ze mee, en de verifier toont per ping de trekking, eerlijk/omgedraaid en of WARM/COLD klopt (✓ matches / ✗ you saw). Bewezen: 25 gespeelde duiken, 75 pings allemaal ✓ (15 omgedraaid = 20%), gemanipuleerde link geeft ✗, Python-HMAC identiek, 360px netjes. RTP ongewijzigd.
- Gedaan: PEEK!/Vault en SONAR pauzeren geluid als het tabblad verborgen is; PEEK!-muziek slaat gemiste stappen over; verify-melding wordt bij een nieuwe crash gewist. Testpagina's alleen in scratch, niets in de repo.
- Idee voor later: check.sh zonder WebGL; PEEK! history inkorten; SONAR-verifier ook de uitbetaling per tegel narekenen.
- Voor Nick: niets

## 2026-11-02
- Gevonden: rooktest volledig ok (15/15), geen console-fouten, screenshots netjes (ook 360px en Vault-skin). Codecheck SONAR (duik, ping, flood-fill, cash-out, max win, seed-rotatie): geen fouten in uitbetaling of fairness; alleen de geschiedenis-array groeide onbeperkt, net als bij PEEK! (backlog).
- Gedaan: check.sh draait index nu ook zonder WebGL (--disable-gpu --disable-webgl) en faalt bij een Uncaught-fout of als de verifier niet het verwachte crashpunt (2.08× voor een vaste seed, nagerekend met Python-HMAC) toont. Waarom: de three.js-crash van 1 nov was op de gewone rooktest onzichtbaar (backlog). Negatieftest: zonder de WebGL-vangst faalt hij (Uncaught + verifier blijft "..."), met de huidige code ok.
- Gedaan: PEEK!/Vault en SONAR kappen de geschiedenis-array af boven 200 rondes (houdt de laatste 100, getoond worden er 30 / 14). Waarom: geen geheugengroei in een tabblad dat dagen open staat bij een operator (backlog). RTP ongewijzigd.
- Idee voor later: SONAR-verifier uitbetaling per tegel; aria-lijst voor SONAR-geschiedenis; og-afbeelding SONAR vernieuwen als het bord verandert.
- Voor Nick: niets

## 2026-11-03
- Gevonden: rooktest volledig ok (alle 12 pagina's + Vault + zonder WebGL), geen console-fouten, screenshots netjes (how-to van SQUISH JAR loopt op 360px onder de vouw maar scrollt). Codecheck SKYLINE: RTP-opbouw klopt (segment 0 draagt de 3%, sprong en cash-out zijn elk precies m waard, max win eerlijk), testhook lekt niets. Wel: de globale Space/Enter-sneltoets kaapte knoppen met toetsenbordfocus. Tab naar SOUND of JUMP + Enter startte een run (inzet weg) of cashte uit; zelfde patroon in LAST REEL, FREEZE, PASS IT, SNEAK, GOOSE 63 en WOBBLE.
- Gedaan: in die 7 games laten Space/Enter een gefocuste knop/link gewoon zijn eigen actie doen; na een muis/touch-klik verliest de knop de focus, zodat Space/Enter voor muisspelers de spelsneltoets blijven. Headless bewezen: oude code SKYLINE en LAST REEL Enter op SOUND = 10.00 inzet weg, nieuwe code 0 in alle 7; Enter op de pagina start nog steeds een run. Geen RTP-wijziging.
- Gedaan: geschiedenisrij in alle 10 toy/SONAR-games heeft nu role=list + aria-label ("Previous rounds" / "Previous dives") met listitems, zoals PEEK! (backlog).
- Let op: tweede rooktest gaf "index (dom): geen DOM-dump". Losse A/B-test: hangt ook op de oude code en op de commit van vannacht (die eerder in 28s klaar was), terwijl de load 13-15 was door andere routines. Dus omgeving, niet de code; index zonder WebGL en alle index-screenshots ok.
- Idee voor later: winst/verlies-chips voor schermlezers; compacte how-to op 360px; check.sh DOM-dump ruimere timeout bij hoge load; codecheck PASS IT of LAST REEL volgende nacht.
- Voor Nick: niets

## 2026-11-04
- Gevonden: rooktest volledig ok (13 pagina's + Vault + zonder WebGL), geen console-fouten, screenshots netjes. Op 360px viel in battles.html de eyebrow uiteen ("PLAYER" los op regel 2). Codecheck PASS IT: RTP-opbouw klopt (route onafhankelijk van crashpunt, cash alleen in handen, max win eerlijk), testhook toont crash pas na de ronde, geluid pauzeert in een verborgen tabblad. Wel: bij een leeg saldo las "join next round" de inzet vóór het bijvullen, waardoor de inzet op 1 sprong; LAST REEL deed hetzelfde en meldde dan "Not enough play money" en weigerde de eerste spin.
- Gedaan: how-to-dialoog in de 8 speelgoedgames (shell.css) scrollt op schermen tot 640px breed of 700px hoog binnen de kaart en de startknop blijft onderaan in beeld (backlog). Getest op 360x640 (SQUISH JAR, LAST REEL, GOOSE 63, PASS IT) en desktop ongewijzigd.
- Gedaan: PASS IT en LAST REEL vullen eerst het speelgeld bij en lezen dan de inzet; LAST REEL meldt het bijvullen aan schermlezers. Geen RTP-wijziging.
- Gedaan: battles.html eyebrow houdt "player vs player" bij elkaar (harde spaties).
- Idee voor later: bijvul-melding overal gelijk; how-to SONAR/SNEAK/PEEK! op 360x640; codecheck LAST REEL of SQUISH JAR volgende nacht.
- Voor Nick: niets

## 2026-11-05
- Gevonden: rooktest volledig ok (13 pagina's + Vault + zonder WebGL), geen console-fouten, screenshots netjes (ook 360px how-to's van SONAR, SNEAK, LAST REEL, SQUISH JAR). Codecheck LAST REEL: uitbetaling, double-k (0,965/E), max win en bonus-cap, seed-vrijgave en testhook kloppen. Wel: lib/sfx.js (8 speelgoedgames) bleef in een verborgen tabblad tonen inplannen op de stilstaande audioklok (de bonusmuziek tikt door), waardoor bij terugkeer alles in één klap afging.
- Gedaan: lib/sfx.js speelt niets als het tabblad verborgen is. Waarom: geen geluidsklont als een operator terugschakelt. Headless bewezen met nep-AudioContext: oude lib 40 geluiden klaargezet tijdens 20 verborgen muziekstappen, nieuwe 0, zichtbaar geluid ongewijzigd. Geen RTP-wijziging.
- Gedaan: bijvul-melding ("Out of play money. Balance topped up to 1,000") voor schermlezers nu ook in PASS IT, SKYLINE, WOBBLE, FREEZE en SQUISH JAR, zoals LAST REEL/GOOSE 63/SONAR 3D (backlog). SKYLINE zet hem vóór "Running", zodat hij niet wordt overschreven.
- Idee voor later: zelfde verborgen-tabblad-vangst in PEEK!/SONAR/SNEAK eigen geluidscode; how-to's op 360x640; codecheck SQUISH JAR volgende nacht.
- Voor Nick: niets

## 2026-11-06
- Gevonden: rooktest volledig ok (13 pagina's + Vault + zonder WebGL), geen console-fouten, screenshots netjes (ook 360px how-to's). Codecheck SQUISH JAR: uitbetaling, rush-ladder, cap, seed-vrijgave, verify, testhook (last pas na de ronde) en geluid in verborgen tabblad kloppen. Wel: SQUISH JAR was bij de focus-fix van 3 nov overgeslagen (Enter op een gefocuste link startte een spin en blokkeerde de navigatie, en na een muisklik op TURBO pakte Space de knop i.p.v. de spin). Daarnaast reageerden lettersneltoetsen ook met Ctrl/Cmd/Alt: Ctrl+A (alles selecteren) startte in SQUISH JAR tien autospins, Cmd+P (printen) opende in LAST REEL de uitbetalingen en in SONAR 3D een ping, Ctrl+J in SKYLINE een sprong.
- Gedaan: SQUISH JAR gebruikt nu dezelfde focusregel als de andere games (BUTTON/A/SUMMARY doen hun eigen actie, muisklik laat geen focus achter). Headless bewezen: oude code Enter op link = spin + navigatie geblokkeerd, nieuwe code niets; Enter op de pagina start nog steeds.
- Gedaan: spelsneltoetsen in 10 games (FREEZE, GOOSE 63, LAST REEL, PASS IT, SKYLINE, SNEAK, SQUISH JAR, WOBBLE, SONAR, SONAR 3D) negeren toetsen met Ctrl/Cmd/Alt, zodat browsersneltoetsen geen inzet of actie starten. Bewezen: oude SQUISH JAR Ctrl+A = auto 10, nieuwe 0; T en A zonder modifier werken nog. Geen RTP-wijziging.
- Idee voor later: zelfde modifier-vangst in PEEK!/SONAR Enter/Space; toetsentest in check.sh; codecheck SONAR 3D volgende nacht.
- Voor Nick: niets

## 2026-11-07
- Gevonden: rooktest volledig ok (13 pagina's + Vault + zonder WebGL), geen console-fouten, screenshots netjes (ook 360px). Codecheck SONAR 3D: fair-pad (layMines, pings, seed-rotatie, verifier-link), stake/ping-kosten, max win, flood en testhooks (geen mijnen zichtbaar tijdens een duik) kloppen. Wel: wie eerst met de pijltjes speelde en daarna met de muis, dook met Enter in de oude, onzichtbare toetsenbordtegel (inzet weg) terwijl SONAR 2D dan eerst de cursor toont.
- Gedaan: SONAR 3D duikt op Enter alleen als de toetsenbordcursor zichtbaar is; anders toont Enter eerst de cursor, zoals SONAR. Headless (CDP) bewezen: oude code pijl + muisklik + Enter = duik en 10 speelgeld weg, nieuwe code idle en 1.000, tweede Enter duikt. Geen RTP-wijziging.
- Gedaan: PEEK!/Vault (Space, Enter in inzetvelden) en SONAR (Space = cash-out) negeren toetsen met Ctrl/Cmd/Alt (backlog). Bewezen: oude PEEK! Ctrl+Space en Cmd+Space = 2 inzetten, nieuwe 0; gewone Space werkt nog.
- Idee voor later: toetsentest in check.sh; cursor na muisklik op laatst gehoverde tegel; codecheck index of battles volgende nacht.
- Voor Nick: niets

## 2026-11-08
- Gevonden: rooktest volledig ok (13 pagina's + Vault + zonder WebGL), geen console-fouten, screenshots netjes (ook 360px). Codecheck battles.html: rekenmodel (pot, fee in hele centen), lazy MIRROR-iframe en reveal kloppen, geen dashes, merkregel schoon. Wel: na "Play it in this page" verdween de gefocuste knop en viel de toetsenbordfocus terug naar het begin van de pagina. Backlogpunt geluid PEEK!/SONAR/SNEAK bleek al gedaan (alle drie suspend bij verborgen tabblad).
- Gedaan: check.sh heeft een toetsentest per game (.routine/keys.html, 11 games): Ctrl+A, Ctrl+Space, Cmd+Enter, Alt+Enter, Cmd+P, Ctrl+J, Ctrl+1 en Space/Enter op een link of knop mogen saldo/ronde niet veranderen, en de gewone starttoets moet wél een ronde starten (controle dat de test echt kijkt). Waarom: de sneltoetsfixes van 3, 6 en 7 nov vallen bij een regressie nu vanzelf op. Negatieftest: kopie met de oude SQUISH JAR-code geeft "FOUT Ctrl+A" (10 autospins), GOOSE 63 zonder modifier-vangst "FOUT Ctrl+1"; huidige code alles ok.
- Gedaan: battles.html zet na "Play it in this page" de focus op de MIRROR-iframe. Headless bewezen: oud BODY, nieuw IFRAME.
- Idee voor later: Escape-test in keys.html; SONAR-verifier uitbetaling per tegel; codecheck index volgende nacht.
- Voor Nick: niets

## 2026-11-09
- Gevonden: rooktest vanuit de iCloud-map faalde op veel pagina's (geen screenshot, "SonarEngine is not defined", passit/world.js niet geladen) door iCloud/fileproviderd bij load tot 216; vanuit een kopie buiten iCloud alles ok (79/80). Toetsentest gaf vals alarm bij gedeelde rondes: FREEZE Ctrl+A "startte iets" omdat de knoptekst vanzelf van JOIN naar NEXT ROUND ging, en de controle faalde als Enter tijdens een lopende ronde viel. Codecheck index: de regel die "house result on €1 bets" bijwerkt stond achter een //-commentaar, waardoor die tegel altijd €0 toonde (ook live op de screenshot na 937.500 rondes).
- Gedaan: index werkt de house-result-teller weer bij (run 3 toont €4,077). Waarom: een kapotte KPI-tegel in de hero schaadt geloofwaardigheid bij casino-eigenaren.
- Gedaan: geschiedenis-chips in SKYLINE (won / caught at x, lost / fell, lost), LAST REEL (won/no win, free spins, with double) en SQUISH JAR (rush, won/paid) hebben een aria-label, zodat winst en verlies niet alleen aan kleur hangen (backlog). battles.html leest het rekenmodel als één zin voor via een aria-live-regel, 500 ms na het schuiven (backlog). Geen RTP-wijziging.
- Gedaan: keys.html negeert bij gedeelde rondes (FREEZE/PASS IT/PEEK!) de knoptekst in de negatieve tests, wacht voor de controle op de inzetfase en telt "YOU JOIN THE NEXT ROUND" mee; check.sh toetsentest budget 40 s en waakhond 180 s. 4x herhaald: alles ok.
- Idee voor later: check.sh standaard vanuit een kopie buiten iCloud; "won" in winst-chip-labels van de overige games; codecheck peek volgende nacht.
- Voor Nick: niets

## 2026-11-10
- Gevonden: rooktest volledig ok (13 pagina's + Vault + zonder WebGL + toetsentest), geen console-fouten, mobiele screenshots (360px) netjes. Codecheck PEEK!/Vault: provably fair (seed pas na de crash vrij, verifier-link), auto cash-out, max win, geschiedenis-kap en verborgen-tabblad-vangst kloppen. Wel: bij een crashpunt van precies 1.00× kon een klik tussen de rondestart (async) en het eerste frame nog uitcashen op 1.00× (inzet terug i.p.v. kwijt).
- Gedaan: check.sh rsynct de site naar een tijdelijke map buiten iCloud en serveert van daaruit (screenshots blijven in .routine/shots). Waarom: dataless iCloud-bestanden gaven op 9 nov FOUT-en zonder echte fout (backlog). Twee volle runs ok (12 min elk).
- Gedaan: PEEK!/Vault casht met de knop of Space alleen uit als de multiplier nog onder het crashpunt ligt. Auto cash-out en max win ongewijzigd, geen RTP-wijziging (dicht juist een lek boven de 97%).
- Gedaan: winst/verlies-chips in GOOSE 63, SNEAK, WOBBLE en SONAR 3D hebben nu een aria-label ("won 2.30×" / "caught, lost", "timber, lost", "mine, lost", "<val>, lost"), zodat alle games gelijk zijn (backlog).
- Idee voor later: PEEK!-chips aria-label; toetsentest crash 1.00×; codecheck sonar volgende nacht.
- Voor Nick: niets

## 2026-11-11
- Gevonden: rooktest ok op 79 punten (13 pagina's + Vault + zonder WebGL + toetsentest + nieuwe verifiertest), mobiele screenshots netjes. Eén melding "index (dom): geen DOM-dump" in de eindrun bij load 10-18; los gedraaid 2x ok (40 s, geen fouten, geen undefined/NaN), dus omgeving zoals op 3 nov. Codecheck SONAR: fair-pad, pings, uitbetaling, max win en testhook kloppen. Wel: met prefers-reduced-motion bleef de achtergrond helemaal leeg (het canvas wordt één keer getekend en daarna door de eerste resize gewist), en in de how-to kon Tab de dialoog uit en gaf Escape de focus niet terug.
- Gedaan: SONAR-verifier rekent een gespeelde duik tegel voor tegel na (backlog). SONAR en SONAR 3D zetten het duikpad (tegels in volgorde, p = ping) en de eindmultiplier in de verifier-link; index.html laadt sonar-engine.js en toont per duik de kans, de multiplier, gratis geopende tegels en of het eindbedrag klopt met het spel. Waarom: een operator of auditor kan nu ook de uitbetaling controleren, niet alleen het mijnenveld. Bewezen: 4.000 gesimuleerde duiken (891 cash-outs, 3.109 mijnen, met pings) 0 afwijkingen; verkeerde x en gewijzigde seed worden herkend. Geen RTP-wijziging (engine onaangeroerd).
- Gedaan: check.sh heeft een verifiertest (.routine/replay.html): speelt 3 SONAR-duiken met het toetsenbord en eist "matches the game" in de verifier. Headless: 4 duiken ok (2 cash-outs, 2 mijnen).
- Gedaan: SONAR tekent de achtergrond bij reduced motion opnieuw na een resize (oud: alpha 0, nieuw: 255); how-to houdt Tab in de dialoog en Escape zet de focus terug op HOW.
- Let op: SONAR 3D kreeg dezelfde link-wijziging maar is niet end-to-end getest (headless speelt de duikanimatie niet af); de code is regel voor regel gelijk aan SONAR.
- Idee voor later: reduced-motion achtergrond in de andere games; SONAR 3D verifier-link testen; index DOM-dump robuuster in check.sh; codecheck sneak volgende nacht.
- Voor Nick: niets

## 2026-11-13
- Gevonden: de nachtronde van 12 nov is niet afgemaakt: 13 bestanden stonden gewijzigd maar niet gecommit en zonder logregel (laatste wijziging 12 nov 08:57). Nagelezen en samenhangend: inzet rondt nooit meer boven het saldo af (10 games), SNEAK how-to houdt Tab binnen de dialoog en Escape zet de focus terug op HOW, FAIR-knop met aria-expanded en Escape, hartslag start weer na SOUND ON, TOPPED UP-banner wist geen latere banner meer, Escape-test in keys.html. Rooktest met alleen die wijzigingen: 81 ok, geen fouten.
- Gevonden (codecheck SNEAK, opnieuw omdat 12 nov niet gelogd was): RTP-pad, cap op 10.000x, seed-vrijgave en testhook kloppen. Wel twee verborgen-tabblad-fouten: (1) tijdens een lopende heist tikte de hartslag in een verborgen tabblad door op de stilstaande audioklok, zodat bij terugkeer alle slagen in één klap afgingen (zelfde fout als lib/sfx.js op 5 nov); (2) de 3D-loop in sneak/world.js en lib/stage.js (SNEAK + de 8 speelgoedgames) vroeg bij terugkeer een nieuw frame aan terwijl het oude nog klaarstond, waardoor elke tabwissel een extra renderloop toevoegt (trager en warmer per wissel).
- Gedaan: SNEAK speelt geen tonen of ruis als het tabblad verborgen is. Headless gemeten op de nieuwe code: 6 oscillatoren in 3 s zichtbaar (hartslag werkt), 0 in 6 s verborgen.
- Gedaan: sneak/world.js en lib/stage.js annuleren het openstaande frame voordat de loop opnieuw start. Headless gemeten op de nieuwe SNEAK: na 5x verbergen/tonen nog precies 1 loop per frame. Let op: de oude code is niet gemeten (testruns liepen vast bij load 20 tot 70 door andere routines); de verdubbeling volgt uit de code, niet uit een meting. GOOSE 63 met de nieuwe stage.js is alleen via de rooktest gedekt.
- Gedaan: SNEAK how-to scrolt binnen de kaart als het scherm te laag is (max-height 100%), zodat START THE HEIST bereikbaar blijft (backlog, deel SNEAK).
- Gedaan: werk van 12 nov meegecommit na controle. Geen RTP-wijziging in deze ronde.
- Rooktest eindrun: 80 ok + 1 melding "index (desk): Failed to fetch sneak/world.js" bij load 40 tot 70; index los 2x gedraaid: 0 fouten. Omgeving, geen sitefout.
- Idee voor later: tabwissel-test (aantal loops) in check.sh zodra de Mac rustiger is; how-to SONAR/PEEK! op lage schermen; codecheck goose volgende nacht.
- Voor Nick: niets (wel: de Mac draaide vannacht op load 40 tot 70, routines lopen daardoor uit; rooktest duurde 45 min i.p.v. 12)

## 2026-11-14
- Gevonden: rooktest basislijn 80 ok + 1 melding "sonar (verifier): test liep niet af" (load rond 10); in de eindrun gewoon ok, dus omgeving. Mobiele screenshot GOOSE 63 op 360px toont een lege startknop in de how-to (ook op 13 nov): uitgezocht, is een screenshot-artefact van virtuele tijd (DOM: tekst aanwezig, knop bovenop, juiste kleur; screenshot in echte tijd toont LET'S GO). Geen sitefout, niets aan gewijzigd.
- Gevonden (codecheck GOOSE 63): rekenmodel klopt. Alle 46 bereikbare posities doorgerekend: geen enkele positie waar beide keuzes alleen vallen hebben (geen vastloper), 63 is nooit bereikbaar zonder risicoworp. Wel: het gouden ei was alleen met muis/touch te kraken (Space deed niets, 3,5 s wachten), de bijvul-melding was alleen een toast (niet voor schermlezers, anders dan op 5 nov gelogd), de how-to liet Tab uit de dialoog en sloot niet op Escape, FAIR had geen aria-expanded/Escape, en er stond een em-dash in de (onbereikbare) "geblokkeerd"-tekst. In SNEAK (fix van 13 nov) bleef na een muisklik op START THE HEIST de focus op HOW staan, waardoor Space de uitleg opnieuw opende i.p.v. uit te cashen.
- Gedaan: how-to houdt Tab binnen de dialoog, Escape sluit en zet de focus terug op HOW, FAIR heeft aria-expanded en sluit op Escape in GOOSE 63, FREEZE, WOBBLE, SKYLINE, PASS IT en SQUISH JAR (backlog). Focus gaat alleen terug naar HOW bij sluiten met het toetsenbord, niet na een muisklik; SNEAK doet dat nu ook. Headless bewezen op GOOSE 63: muisklik = focus BODY, toetsenbord = focus HOW, FAIR Escape = dicht + aria-expanded false. Toetsentest in check.sh dekt Escape/Tab nu in 8 games (8x ok).
- Gedaan: GOOSE 63: ei krijgt focus zodat Space/Enter het kraakt (tekst "tap the egg or press space"), bijvul-melding ook voor schermlezers, em-dash weg. Let op: het ei is niet end-to-end getest (headless komt geen worp door de dobbelanimatie); de wijziging is twee regels (focus bij openen, blur bij kraken).
- Geen RTP-wijziging (engine onaangeroerd). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: ei-test via echte-tijd-run; Tab-val in LAST REEL en SONAR 3D; codecheck freeze volgende nacht.
- Voor Nick: niets

## 2026-11-17
- Gevonden: geen nachtrondes op 15 en 16 nov (Claude-app-login verlopen). Rooktest basislijn 81 ok, 0 fouten (ook 360px netjes). Codecheck FREEZE: rekenmodel (crashOf, multAt, 97%) en fair-paneel kloppen, maar drie uitbetalingsfouten die PEEK! al niet meer heeft: (1) een klik tussen de rondestart en het eerste frame bij crash 1.00× bevroor nog op 1.00× (inzet terug i.p.v. kwijt, 4% van de rondes heeft crash 1.00×); (2) auto freeze betaalde de framewaarde (na een tabsprong of traag frame méér dan het doel, bv. 2.22 bij doel 2) of werd juist gemist als het frame voorbij het crashpunt sprong, en auto = crashpunt werd "caught"; (3) wie tot het maximum van 10.000× bleef staan werd caught i.p.v. uitbetaald. PEEK!-chips hadden nog geen aria-label.
- Gedaan: FREEZE: handmatig bevriezen alleen onder het crashpunt, auto freeze betaalt exact het doel zodra doel ≤ crashpunt (ook na een frame-gat), max win 10.000× betaalt altijd, bots met een doel onder het crashpunt bevriezen ook na een tabsprong. Waarom: uitkomst moet onafhankelijk zijn van framerate en tabblad, zoals in PEEK!. RTP-sim 2.000.000 rondes met deze regels: auto 1.01/1.5/2/5/10/100 = 96,99/96,97/96,95/96,88/96,77/96,84% (theorie 97%, binnen de ruis). Headless bewezen oud vs nieuw (scratch-kopie, rAF via setTimeout, zonder WebGL): klik bij crash 1.00× oud 1000 nieuw 990; auto 2 bij crash 2 oud caught nieuw +10; frames van 5 s, auto 2, crash 3 oud 2.22× nieuw 2.00×; crash 2.1 oud caught nieuw 2.00×; crash 10.000 oud caught nieuw 10.000×. Engine onaangeroerd.
- Gedaan: FREEZE- en PEEK!-geschiedenischips hebben een aria-label ("owl turned at 2.00×", "crash at 2.00×" / NL "gecrasht bij") (backlog).
- Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: dezelfde drie checks in SKYLINE en PASS IT; crash-1.00×-klik als vaste test in check.sh; codecheck wobble volgende nacht.
- Voor Nick: niets

## 2026-11-18
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck WOBBLE: engine (true odds, edge alleen in eerste trek, max win 10.000x met eerlijke valkans), stake-afronding, Escape/Tab, focus en testhook kloppen. Wel: het FAIR-paneel noemde de cap van 92% op de valkans en de max-win-regel niet, zodat een narekenaar bij zwakke torens of grote multipliers een andere kans uitrekent dan het spel toont. Backlog SKYLINE/PASS IT: SKYLINE klik bij crash 1.00x was al veilig (canAct eist 1.01), max win ok, maar auto cash betaalde de framewaarde (tot ~1% boven het doel) of miste het doel als de crash tussen twee frames lag. PASS IT: auto betaalde de framewaarde en werd na een verborgen tabblad gemist (ronde loopt op wandklok door, bij terugkeer meteen BOOM).
- Gedaan: SKYLINE auto cash betaalt exact het doel (naar boven op de cent) zodra doel <= crashpunt, ook als een frame erover sprong; na een sprong boven het doel de startwaarde van het segment. PASS IT auto cash wordt alleen uit de route bepaald (nooit uit de crash): exact het doel als je de bom vasthoudt terwijl hij het doel passeert, anders de multiplier op het moment van vangen, ook na een tabsprong ingehaald. Waarom: uitkomst onafhankelijk van framerate en tabblad, zoals PEEK! en FREEZE. RTP-sim 3.000.000 rondes (rAF 5-100 ms, PASS IT ook met tabsprongen tot 23 s): SKYLINE auto 1.5/2/5 = 97,02/97,04/97,10%, PASS IT 97,05/96,94/96,85% (frames) en 97,00/97,10/97,21% (tabsprongen); theorie exact 97% (uitbetaling ligt vast vóór de crash, P(crash >= m) = 0,97/m). Headless (rAF via setTimeout, 3% kans op 6 s gat, auto 1.5): SKYLINE winst altijd exact 1.50x, PASS IT 1.50 of de vangwaarde (1.52, 1.56, 2.03...). Let op: de vergelijking met de oude code leverde onder virtuele tijd te weinig rondes op, dus oud niet gemeten; de fout volgt uit de code. Engines onaangeroerd.
- Gedaan: WOBBLE FAIR-paneel noemt nu de cap van 92% en de max-win-regel (valkans 1 - huidig/10.000, x0,97 bij de eerste trek). Geen RTP-wijziging.
- Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: auto-cash-test in check.sh; WOBBLE blokken kiezen met pijltjes; WOBBLE-verifier op index; codecheck skyline volgende nacht.
- Voor Nick: niets


## 2026-11-19
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck SKYLINE: engine, auto cash (18 nov), canAct en testhook kloppen. Wel een racefout: na een ronde wacht toIdle 360 ms op de fade, maar zette de fase al op idle; een tweede RUN/Space in dat venster (of een klik net als de automatische terugkeer na 3,6 s start) startte een run, waarna de fade die run wiste (seg = null). Gevolg: inzet afgeschreven, frame-loop crasht (TypeError), spel bevroren tot herladen. Headless gereproduceerd: phase run, seg null, mult 1, saldo 990,5. SONAR how-to in liggend formaat (740x360): kaart gecentreerd zonder scroll, titel en START DIVING buiten beeld en de backlink lag over de dialoog (backlog). PEEK! heeft geen how-to-dialoog; de shell-games scrollen al binnen de kaart.
- Gedaan: SKYLINE heeft een tussenfase 'fade': een druk tijdens de fade wacht op dezelfde belofte en start daarna precies één run. Bewezen headless: 8 rondes met dubbele druk tijdens de fade, elke keer 1 run met lopende segT en 1 inzet. Geen RTP-wijziging (engine onaangeroerd).
- Gedaan: SONAR how-to scrolt (overflow-y auto), begint op lage schermen (max-height 620px) bovenaan en ligt boven de backlink (z-index 40). Gemeten 740x360: scrollHeight 517, START DIVING na scrollen volledig in beeld; desktop ongewijzigd.
- Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: racetest in check.sh; andere games op async fase-overgangen nalopen; codecheck passit volgende nacht.
- Voor Nick: niets

## 2026-11-20
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck PASS IT: engine (één crash per kamer, route onafhankelijk van c), handmatig cashen (tick eerst bijwerken), auto cash uit de route (18 nov), MIN_CASH bij crash 1.00x, stake-afronding, Escape/Tab en testhook (crash pas na de ronde) kloppen. Wel: PASS IT was de enige game met geschiedenischips zonder aria-label. LAST REEL sloot de how-to niet op Escape en liet Tab uit de how-to en de paytable; SONAR 3D sloot op Escape maar zonder Tab-val en zonder focus terug; FAIR in beide zonder aria-expanded.
- Gedaan: LAST REEL en SONAR 3D: how-to (en LAST REEL paytable) houdt Tab binnen de dialoog, Escape sluit en zet de focus terug op HOW/PAYS (alleen bij toetsenbord, niet na een muisklik), FAIR heeft aria-expanded en Escape zet de focus terug op FAIR (backlog). Toetsentest dekt Escape/Tab nu in 10 games (beide nieuw ok).
- Gedaan: PASS IT-chips hebben een aria-label ("bomb blew at 2.00×" / "fuse burnt out at 10,000×"), zodat alle games gelijk zijn.
- Geen RTP-wijziging (engines onaangeroerd). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: PAYS-dialoog in de toetsentest; bots inhalen na een tabsprong in PASS IT; codecheck lastreel volgende nacht.
- Voor Nick: niets

## 2026-11-21
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck LAST REEL: engine (both ways, 5 of a kind één keer, scatter, k = 0,965 / E), double-keuze (stop ligt vast vóór de keuze), max-win-cap in de free spins, stake-afronding, focus/Escape en testhook (alleen gelande rollen) kloppen. Wel: na een winst zet het spel een timer van 2,2 s die de banner verbergt; wie snel opnieuw draait kreeg de banner van de volgende spin (LAST REEL!, BIG WIN, FREE SPINS!) door die oude timer te vroeg weggehaald.
- Gedaan: LAST REEL banner-token: de timer verbergt alleen nog de banner die hij zelf hoort te verbergen. Geen RTP-wijziging (engine onaangeroerd).
- Gedaan: SONAR en SONAR 3D: de eerste pijltoets na muis- of touchgebruik zet de cursor op de laatst gehoverde tegel i.p.v. de oude toetsenbordpositie (backlog). Headless bewezen op SONAR: 3 hoverpunten, eerste pijl = de gehoverde tegel, tweede pijl = één kolom verder. SONAR 3D is regel voor regel gelijk maar niet end-to-end getest.
- Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: banner-timers in andere games nalopen; SONAR 3D cursor e2e; codecheck squish volgende nacht.
- Voor Nick: niets

## 2026-11-22
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck SQUISH JAR: engine (droptabellen tellen op tot 100.000, deterministische sim, chains, retrigger tot 15 pours, cap), stake-afronding, focus/Escape, verify en testhook (geen verborgen uitkomst) kloppen. Wel: (1) bij een capped GOLD RUSH-ronde toonden de rush-banner en de HUD de volle rush-winst i.p.v. wat er na de cap van ×10.000 werkelijk betaald wordt (uitbetaling zelf was goed); (2) og:description zei "multiplier up to ×10" terwijl de ladder met retriggers tot ×100 gaat. Banner-timers in alle games nagelopen (backlog): alleen opeenvolgende awaits of timers met clearTimeout/token, geen fout zoals LAST REEL had. SONAR (speerpunt) had als enige nog een FAIR-knop zonder aria-expanded en Escape zette de focus niet terug.
- Gedaan: SQUISH JAR rush-banner en HUD tonen bij de cap het werkelijk betaalde deel (×10.000 min de basiswinst); og-tekst zegt nu "climbs to ×10, up to ×100 on a retrigger". Geen RTP-wijziging (engine onaangeroerd); capped pad niet end-to-end getest (te zeldzaam).
- Gedaan: SONAR FAIR heeft aria-expanded en Escape zet de focus terug op FAIR, zoals de andere games.
- Gedaan: toetsentest (keys.html) test nu ook FAIR (aria-expanded + Escape + focus) in 10 games en de LAST REEL paytable (PAYS: Tab binnen, Escape, focus) (backlog). Los gedraaid op sonar/lastreel/squish: alles ok.
- Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: capped-ronde testhook voor SQUISH; Tab-volgorde op 360px; codecheck sonar3d volgende nacht.
- Voor Nick: niets

## 2026-11-23
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck SONAR 3D: rekenmodel (zelfde engine als SONAR), fair-link, ping-kosten, max win, busy-bewaking en testhook kloppen. Wel: een tik op een schelp direct na een mijn of cash-out startte meteen een nieuw rif, waardoor de overige mijnen (komen tot 1,6 s na het einde boven) en de debrief weg waren voordat de speler ze zag. SONAR 2D: Escape met how-to én FAIR open sloot beide en zette de focus op FAIR (backlog).
- Gedaan: SONAR 3D negeert tikken op schelpen in de eerste 1,2 s na een ronde; NEW DIVE en Enter werken meteen. Headless bewezen (WebGL-fallback): 6/6 rondes (bust en cash) blijven staan bij een directe tik, een tik na 1,3 s geeft een vers rif. Geen RTP-wijziging.
- Gedaan: SONAR Escape sluit eerst alleen de how-to (focus HOW), een tweede Escape sluit FAIR (focus FAIR, aria-expanded false). Headless bewezen.
- Gedaan: verifier-link SONAR 3D end-to-end getest (backlog): 10 rondes in node nagespeeld met dezelfde regels (3/5/8/12 mijnen, 4 met pings, 5 busts, flood-opens), link gebouwd zoals fairUI(), door index.html gehaald: 10/10 "matches the game". Index onaangeroerd.
- Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: zelfde tik-na-einde-check in SNEAK/WOBBLE; verifier-test in check.sh; codecheck index volgende nacht.
- Voor Nick: niets

## 2026-11-24
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck INDEX: verifier (PEEK!/SONAR, HMAC, replay), omzetcalculator, typer en formulier kloppen. Wel in het rekenlab: (1) bij max multiplier 100× waren de bakgrenzen niet oplopend (…, 100, 1000, 101): een lege "1k+"-staaf en de theorielijn zakte daar onder de nul-as; (2) de theorielijn telde de gecapte massa (alles wat boven max zou crashen landt óp max) nergens mee, bij 100× zat de laatste staaf 0,97% vs theorie 0,87%; (3) de statische HTML toonde cash-out 2.00× / 48.5% terwijl de slider op 4.01× / 24.2% staat. Gesimuleerde feed kon "cashed out 1.20×" tonen bij een crash onder 1.20×.
- Gedaan: rekenlab-bakken lopen altijd op; bij max ≤ 1000× krijgt de cap een eigen staaf, theorie = P(c≥a) − P(c≥b) met P = RTP/v tot de cap en 0 erboven; label "1k+" alleen voor bakken vanaf 1000. Headless bewezen (canvas los gerenderd bij 100× en 10.000×): theorielijn volgt alle staven, geen dip meer. Waarom: het rekenlab is het bewijsstuk voor casino's, de lijn moet kloppen bij elke instelling.
- Gedaan: statische startwaarden rekenlab gelijk aan de JS (4.01× / 24.2%); feed laat alleen winnen als het crashpunt ≥ 1.20× is.
- Geen RTP-wijziging (geen engine aangeraakt). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: x-aslabels rekenlab als bereik; histogram-check in check.sh (theorie ≥ 0 bij elke max); codecheck battles volgende nacht.
- Voor Nick: niets

## 2026-11-25
- Gevonden: rooktest basislijn alle pagina's ok, 0 fouten, screenshots (ook 360px, battles over de hele lengte) netjes. Codecheck BATTLES: feiten nagelopen tegen de MIRROR-code (12 kaarten met dezelfde namen, hand van 4, 2:00 + 1:00 sudden death met dubbele supply en meltdown in de laatste 20 s, fee afgerond naar beneden, HMAC 5 minuten, rating-gap/pair-limit/blokkades/zelfde netwerk) en de SURGE-README (scoreformule, heat, overdrive, 8x10, 5 kleuren): alles klopt. MIRROR laadt nog pas na een klik, geen merknamen. Wel: de sliders van de fee-calculator (battles) en van het rekenlab/omzetcalculator (index) lieten schermlezers het kale sliderpunt horen ("30" voor cash-out 4.01×, "3" voor max 10.000×).
- Gedaan: rekenlab-aslabels staan nu op de bakgrenzen met een streepje (staaf tussen "3" en "5" = crash 3 tot 5), "1k"/"5k"/"10k" i.p.v. "1k+", de cap-staaf heeft zijn max als label (backlog). Headless bekeken bij max 100× en 5.000×.
- Gedaan: alle sliders op index (7) en battles (3) hebben aria-valuetext gelijk aan wat de pagina toont (index generiek via de <output>, "4.01 times", "€2.00"; battles "€10 per player", "5.0 percent", "1,000 matches per day"). Headless bewezen: waarden volgen na een wijziging.
- Geen RTP-wijziging (geen engine aangeraakt). Eindrun rooktest: alles ok, 0 fouten.
- Idee voor later: rekenlab-labels leesbaar op mobiel; aria-valuetext in de games; codecheck peek volgende nacht.
- Voor Nick: niets

## 2026-11-26
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck PEEK!: seed/hash/verifier, crashformule, startRun-bewaking, tabsprong (nooit voorbij de crash), max win, refill en crash-1.00×-klik kloppen. Wel: (1) auto cash-out werd per frame rechtstreeks uit het invoerveld gelezen: wie tijdens een lopende ronde bij 3× "25" intypte werd bij de "2" meteen op 2.00× uitgecasht; (2) saldo werd niet op centen afgerond (inzet 3,33 een paar keer: saldo toont 990.01 maar is 990.0099…, inzet 990.01 gaf "Not enough play money"); (3) Enter in het inzetveld na een verloren ronde deed niets (alleen blur) terwijl de knop BET NEXT ROUND toont; (4) ½ bij een leeg inzetveld gaf een leeg veld.
- Gedaan: PEEK!/Vault auto cash-out telt pas na bevestigen (Enter, Tab, klik ernaast); een waarde die tijdens de ronde wordt bevestigd en al gepasseerd is geldt vanaf de volgende ronde. Headless bewezen (frame-loop via setTimeout): typen van "2" bij 2,3×+ casht niet uit, bevestigen ook niet, daarna 4 rondes automatisch exact 2.00× (+6.66 op inzet 3.33).
- Gedaan: PEEK! saldo, winst en knoplabel in hele centen (afronden, niet afkappen: geen RTP-effect); Enter in het inzetveld zet na een verloren ronde in voor de volgende ronde (bewezen: "Bet of 3.33 goes into the next round."); ½ valt terug op 1.
- Geen RTP-wijziging (crashformule en uitbetaalmoment onaangeroerd). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: zelfde auto-veld-check in FREEZE; centen-afronding in de andere games nalopen; codecheck sonar volgende nacht.
- Voor Nick: niets

## 2026-11-27
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck SONAR: engine (exacte kansen, stapwinst, eerste tegel 0,975/p), seed/hash/verifier-link, pings (kosten, HMAC, 80%), proven-mine-bevestiging, flood, max win, debrief-timer en testhook (alleen publieke info) kloppen. Wel: (1) een dubbelklik op CASH OUT startte met de tweede klik meteen een nieuw bord (knop is dan al DIVE): winst, mijnen en debrief weg; een ingehouden Enter deed hetzelfde na een mijn en kon op het nieuwe bord direct opnieuw inzetten; (2) na een ronde een ander aantal mijnen kiezen liet "new board · 5 mines" op de knop staan; (3) de pingknop toonde buiten een duik de prijs van de vorige inzet; (4) saldo niet op hele centen (zelfde als PEEK! gisteren), pingknop kon aan staan terwijl het saldo net te laag was.
- Gedaan: SONAR negeert een klik op DIVE in de eerste 0,5 s na het einde van een duik en negeert herhaalde Enter (toets ingehouden). Headless bewezen: dubbelklik op CASH OUT laat "won 3.77" en de debrief staan, een klik na 0,6 s geeft een nieuw bord.
- Gedaan: mijnkeuze na een ronde werkt het knoplabel bij (bewezen: "new board · 8 mines"); pingknop toont buiten een duik "10%" en tijdens de duik de echte prijs in centen (0.33 bij inzet 3.33).
- Gedaan: SONAR-saldo in hele centen (afronden van het saldo, niet van de uitbetaling: geen RTP-effect), pingknop gebruikt dezelfde afgeronde prijs als de afschrijving.
- Geen RTP-wijziging (sonar-engine.js onaangeroerd). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: zelfde dubbelklik-check in SONAR 3D en de andere games; replay met pijltjestoetsen; codecheck sneak volgende nacht.
- Voor Nick: niets

## 2026-11-28
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck SNEAK: engine (stapwinst, diamond dash op de cap), seed/hash/layout/draws, start/top-up, inzet-afronding, dubbelklik op CASH OUT, tik vlak na het rondeeinde (busy tot na de reset, onthulling blijft staan) en testhook (geen verborgen uitkomst) kloppen. Wel: (1) een ingehouden 1/2/3 liep vanzelf door en zette na een gepakte ronde meteen een nieuwe heist in; (2) saldo niet op hele centen. Backlog auto-veld: FREEZE, SKYLINE en PASS IT lazen het auto-veld per frame, dus wie tijdens een ronde bij 3× "25" intypte werd op de "2" al uitgecasht (zelfde fout als PEEK! op 26 nov).
- Gedaan: SNEAK negeert herhaalde toetsen (ingehouden 1/2/3, Space, Enter). Headless bewezen: ingehouden 1 op een vers bord doet niets (saldo 1000), een verse 1 zet in (990).
- Gedaan: SNEAK-saldo in hele centen (afronden van het saldo, niet van de uitbetaling: geen RTP-effect). Niet end-to-end getest (3D-run liep vast in headless), wijziging is twee regels.
- Gedaan: FREEZE, SKYLINE en PASS IT: auto-doel telt pas na bevestigen (Enter, Tab, klik ernaast). In FREEZE geldt een doel dat bij bevestigen al gepasseerd is vanaf de volgende ronde. Headless bewezen op FREEZE (zonder WebGL, frame-loop via setTimeout): "1.2" typen bij 1,5× bevriest niet, bevestigen ook niet, daarna 2 rondes exact op 1.20 en 1 ronde gepakt bij crash 1.17. SKYLINE en PASS IT zijn dezelfde wijziging maar niet end-to-end getest.
- Geen RTP-wijziging (geen engine aangeraakt, uitbetaalregels van auto ongewijzigd). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: auto-cash SKYLINE/PASS IT e2e; e.repeat in de andere games; codecheck goose volgende nacht.
- Voor Nick: niets

## 2026-11-29
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots (ook 360px) netjes. Codecheck GOOSE 63: engine (weging per worp, ei-tabel telt op tot 1, startregel 6+3/5+4, bounce op 63, cap), seed/throw/egg-draws, inzet-afronding, dubbelklik op CASH OUT (busy tot na de reset) en testhook (geen verborgen uitkomst) kloppen. Wel: (1) een ingehouden 1 of 2 gooide vanzelf door en zette na een verloren ronde meteen een nieuw spel in; (2) saldo niet op hele centen; (3) het ei kraakte alleen met Space/Enter zolang de focus op het ei stond (na een klik naast het ei deed Space niets tot de 3,5 s om waren); (4) bij een max win vóór vak 63 stond er "SQUARE 63 REACHED". Backlog e.repeat: FREEZE, PASS IT, SKYLINE en WOBBLE hadden dezelfde ingehouden-toets-fout (ingehouden Space zette in en bevroor/cashte direct weer).
- Gedaan: GOOSE 63 negeert herhaalde toetsen (1, 2, Space, Enter); Space of Enter kraakt het ei waar de focus ook staat; saldo in hele centen (afronden van het saldo, niet van de uitbetaling: geen RTP-effect); statusregel "MAX WIN ON SQUARE n" als de cap de ronde eindigt. Headless bewezen (zonder 3D, 25 rondes met inzet 3,33): ingehouden 1 op een vers bord doet niets (saldo 1000), verse 1 zet in (996,67), 3 eieren gekraakt met Space/Enter met focus op de pagina, 0 saldo's buiten hele centen, 0 starts door ingehouden toetsen. Hiermee is ook het backlogpunt "ei kraken met Space/Enter e2e" afgedaan.
- Gedaan: FREEZE, PASS IT, SKYLINE (Space/Enter) en WOBBLE (1, 2, Space, Enter) negeren herhaalde toetsen; pijltjes in WOBBLE en springen in SKYLINE herhalen nog wel. Headless bewezen in alle vier: 20x ingehouden toets laat het saldo op 1.000,00, een verse toets zet in (990,00).
- Geen RTP-wijziging (geen engine aangeraakt). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: e.repeat in LAST REEL/SQUISH/SONAR 3D; held-key-test vast in check.sh; codecheck freeze volgende nacht.
- Voor Nick: niets

## 2026-12-01
- Gevonden: rooktest basislijn 81 ok, 0 fouten. Codecheck FREEZE (kort): saldo werd niet op hele centen afgerond (zelfde als PEEK!/SONAR/SNEAK/GOOSE).
- Gedaan: FREEZE-saldo in hele centen bij elke UI-update (afronden van het saldo, niet van de uitbetaling: geen RTP-effect). Niet end-to-end getest, één regel.
- Geen RTP-wijziging. Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: centen-afronding SKYLINE/PASS IT/WOBBLE; e.repeat LAST REEL/SQUISH/SONAR 3D; codecheck wobble volgende nacht.
- Voor Nick: niets

## 2026-12-02
- Gevonden: rooktest basislijn 81 ok, 0 fouten. Codecheck WOBBLE: pull/cashOut/newTower in orde (busy tot de nieuwe toren klaar is, dus een tik vlak na het einde van de ronde wist de onthulling niet), e.repeat al afgevangen. Wel: het saldo werd niet op hele centen afgerond, en in SKYLINE en PASS IT net zo.
- Gedaan: SKYLINE, PASS IT en WOBBLE ronden het saldo bij elke UI-update af op hele centen (afronden van het saldo, niet van de uitbetaling: geen RTP-effect). Niet end-to-end getest, één regel per game.
- Geen RTP-wijziging. Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: centen in LAST REEL/SQUISH/SONAR 3D; e.repeat in LAST REEL/SQUISH/SONAR 3D; codecheck skyline volgende nacht.
- Voor Nick: niets

## 2026-12-03
- Gevonden: rooktest basislijn alles ok. Codecheck: SQUISH JAR en SONAR 3D rondden het saldo niet af op hele centen (LAST REEL deed dat al via r2); LAST REEL, SQUISH JAR en SONAR 3D reageerden op een ingehouden Space/Enter (auto-repeat kon direct een nieuwe spin/duik starten of cashen).
- Gedaan: SQUISH JAR en SONAR 3D ronden het saldo bij elke update af op hele centen (saldo, niet uitbetaling: geen RTP-effect).
- Gedaan: LAST REEL, SQUISH JAR en SONAR 3D negeren herhaalde Space/Enter (e.repeat), zoals de andere games sinds 29 nov. Niet end-to-end getest, één regel per game.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: held-key-test in check.sh; codecheck skyline volgende nacht; SONAR replay met pijltjes.
- Voor Nick: niets

## 2026-12-04
- Gevonden: rooktest basislijn alles ok (ook toetsen- en verifiertests), geen nieuwe fouten.
- Gedaan: SONAR replay na een duik stapt nu ook met pijltje links/rechts (op het bord en elders op de pagina, niet in invoervelden of met de uitleg open); backlogpunt. Omhoog/omlaag op het bord blijft de cursor. Niet end-to-end getest.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: replay-pijltjes e2e; held-key-test in check.sh; codecheck skyline.
- Voor Nick: niets

## 2026-12-05
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten. Backlogcheck sliders: index zet aria-valuetext al dynamisch voor alle sliders (ook de omzetcalculator), peek/sonar/games hebben geen sliders: punt afgevinkt.
- Gedaan: index rekenlab-histogram schaalt op smalle schermen de tekst mee (tot 1,8x, ~11px op een telefoon i.p.v. ~6px), toont dan elk tweede grenslabel (eerste en laatste altijd), cash-out-label blijft binnen de grafiek, en hertekent bij resize. Backlogpunt. Niet visueel gecontroleerd op 360px (screenshot toont alleen de vouw).
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: scroll-screenshot rekenlab op 360px; held-key-test in check.sh; codecheck skyline.
- Voor Nick: niets

## 2026-12-06
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten.
- Gedaan: FREEZE, SKYLINE en PASS IT normaliseren het auto-cash-veld bij bevestigen (onder 1.01 terug naar 0, afgerond op centen, max 10.000 = max win), zodat het veld toont wat echt geldt; backlogpunt. Niet end-to-end getest.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: e2e-test auto-veld; held-key-test in check.sh; codecheck skyline.
- Voor Nick: niets

## 2026-12-07
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten.
- Gedaan: GOOSE 63 zet na het gouden ei de focus terug op de knop waar de toetsenbordspeler stond (muisgebruikers houden geen focus); backlogpunt. Niet end-to-end getest.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: e2e-test ei-focus; held-key-test in check.sh; codecheck skyline.
- Voor Nick: niets

## 2026-12-08
- Gevonden: rooktest alles ok, maar op 360px was het inzetveld in de speelgoedgames (SKYLINE e.a. via lib/shell.css) zo smal dat "10" afgekapt als "1(" zichtbaar was.
- Gedaan: lib/shell.css mobiel: inzetveld minimaal 56px, iets kleinere letter, smallere ½/2× knoppen; geldt voor goose, freeze, wobble, skyline, passit, lastreel, squish, sonar3d. Screenshot 360px gecontroleerd.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: inzetveld met 1000+ op 360px nalopen; held-key-test in check.sh; codecheck skyline.
- Voor Nick: niets

## 2026-12-09
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten. Codecheck skyline: readStake/rondestart in orde (max 500, nooit boven saldo, bijvullen onder 1).
- Gedaan: index-formulier checkt de honeypot nu vóór het uitschakelen van de knop, zodat er geen vastgelopen "Sending..." meer blijft staan; backlogpunt. Formuliermarkup en FormSubmit-doel ongemoeid. Niet end-to-end getest.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: SKYLINE inzetveld met centen op 360px; held-key-test in check.sh; reduced-motion canvasachtergronden.
- Voor Nick: niets

## 2026-12-10
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten. Backlogcheck: LAST REEL, SQUISH JAR en SONAR 3D negeerden ingehouden Space/Enter al, maar lettertoetsen niet.
- Gedaan: ingehouden lettertoetsen genegeerd (SQUISH T/A wisselde turbo/auto steeds aan/uit, SONAR 3D P flipte de ping, LAST REEL D voor double); backlogpunt afgesloten. Niet end-to-end getest.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: held-key-test lettertoetsen in check.sh; SKYLINE inzetveld met centen op 360px; reduced-motion canvasachtergronden.
- Voor Nick: niets

## 2026-12-11
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten (battles 360px nagekeken).
- Gedaan: PEEK!/Vault Heist tonen je eigen inzet nu al tijdens de inzetfase bovenaan de spelerslijst (gouden YOU-rij met …, telt mee in het aantal spelers, verdwijnt bij annuleren); backlogpunt. Niet end-to-end getest.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: e2e-test eigen bet in inzetfase; held-key-test lettertoetsen in check.sh; reduced-motion canvasachtergronden.
- Voor Nick: niets

## 2026-12-12
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten.
- Gedaan: check.sh doet de DOM-dump per pagina nu tot 2 keer als de uitvoer leeg is, zodat een vals "geen DOM-dump" onder hoge load verdwijnt; backlogpunt. Alleen de rooktest gewijzigd, site ongemoeid.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: zelfde herkansing voor vault- en nogl-dump; held-key-test lettertoetsen in check.sh; reduced-motion canvasachtergronden.
- Voor Nick: niets

## 2026-12-13
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten.
- Gedaan: check.sh herkanst nu ook de vault- en index-zonder-WebGL-DOM-dump tot 2 keer bij lege uitvoer (zoals 12 dec per pagina), tegen valse "geen DOM-dump" onder load. Alleen de rooktest gewijzigd, site ongemoeid.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: held-key-test lettertoetsen in check.sh; reduced-motion canvasachtergronden; codecheck wobble.
- Voor Nick: niets

## 2026-12-14
- Gevonden: rooktest basislijn alles ok, geen nieuwe fouten. Codecheck wobble: pull/cashOut/readStake in orde (busy-vlag, inzet nooit boven saldo).
- Gedaan: WOBBLE blokken kiezen met het toetsenbord: pijl omhoog/omlaag loopt door de pakbare blokken (met schermlezertekst), Enter trekt; how-to vermeldt het. Backlogpunt. Niet end-to-end getest.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: toren meedraaien naar een gekozen blok op de achterkant; held-key-test lettertoetsen in check.sh; reduced-motion canvasachtergronden.
- Voor Nick: niets

## 2026-12-15
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots netjes (lege GOOSE-knop op 360px is het bekende artefact). Codecheck PASS IT: inzet, auto-cash, route en uitbetaling in orde; wel misten de bots na een verborgen tabblad hun cash-out en gingen ze onterecht mee in de BOOM. WOBBLE: pijltje omhoog/omlaag voordat de 3D geladen was gaf een fout.
- Gedaan: PASS IT-bots cashen op het exacte moment langs de route, ook in ingehaalde tijd (alleen weergave). Bewezen met nepklok: 1500 rondes op 60 fps en 1500 met sprongen van 9 s, geen bot boven het crashpunt, aandeel uitgecasht 27% en 29%.
- Gedaan: WOBBLE draait bij pijltjesselectie naar de dichtstbijzijnde hoek als het blok na slepen van opzij staat, en negeert pijltjes tot de 3D geladen is. Selectie met pijltjes is end-to-end getest; het meedraaien zelf niet visueel.
- Gedaan: rooktest (keys.html) controleert nu in alle 11 games ingehouden toetsen (Space, Enter, 1, 2, 3, T, A, P, D) en de pijltjesselectie van WOBBLE.
- Geen RTP-wijziging (geen engine of uitbetaling aangeraakt). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: screenshot van het meedraaien in WOBBLE; codecheck skyline; 360px-screenshots in echte tijd.
- Voor Nick: niets

## 2026-12-16
- Gevonden: rooktest basislijn 81 ok, 0 fouten, screenshots netjes. Codecheck SKYLINE met echte muis- en toetsinvoer (headless): (1) inzetveld leegmaken sprong meteen terug op 1, dus "25" typen gaf 125 en "7.5" gaf 7.55 (code ook in FREEZE en PASS IT); (2) een muisklik precies op het bedrag in CASH OUT kon verloren gaan, omdat die tekst elk frame vervangen wordt (1 van 3 kliks tijdens een run).
- Gedaan: SKYLINE, FREEZE en PASS IT laten het inzetveld met rust zolang je typt; bij Enter of klik ernaast wordt het gecontroleerd (1 tot 500, nooit boven saldo). Bewezen in alle drie: 25 en 7.5 blijven staan, 1000 wordt 500.
- Gedaan: lib/shell.css: tekst binnen een knop vangt geen muis meer af, de knop zelf krijgt de klik (alle 8 speelgoedgames). Bewezen: SKYLINE 10 van 10, FREEZE 4 van 4 en PASS IT 4 van 4 kliks op het bedrag raak.
- Gedaan: rooktest (keys.html) controleert het leegmaken van het inzetveld in alle 11 games en de klik-regel in SKYLINE, FREEZE en PASS IT.
- Geen RTP-wijziging (geen engine of uitbetaling aangeraakt). Eindrun rooktest: 81 ok, 0 fouten.
- Idee voor later: CDP-testscript vast in .routine; knoptekst alleen bij verandering herschrijven; codecheck lastreel.
- Voor Nick: niets

## 2026-12-19
- Gevonden: rooktest basislijn alles ok; codecheck LAST REEL (spin, double-keuze, aftelling, uitbetaling) in orde. Alle screenshots tonen de how-to-dialoog, dus bord en knoppen waren niet te beoordelen.
- Gedaan: check.sh maakt voor elke game met how-to-dialoog een extra 360px-shot zonder dialoog (<game>-play360.png, frame.html?nohow=1 zet de how-sleutel). Backlogpunt. 10 games, screenshots netjes (SKYLINE en LAST REEL bekeken). Alleen de rooktest gewijzigd, site ongemoeid.
- Geen RTP-wijziging. Eindrun rooktest: alles ok.
- Idee voor later: inzetveld 360px met grote bedragen meten; play360 ook voor desktop; codecheck squish.
- Voor Nick: niets

## 2026-12-20
- Gevonden: rooktest basislijn alles ok, play360-screenshot SQUISH JAR netjes. Codecheck SQUISH JAR: inzet, auto, uitbetaling en verifier in orde; wel bleef de game voorgoed op busy (inzet weg, knoppen dood) als de 3D-animatie halverwege een fout gooide.
- Gedaan: SQUISH JAR bepaalt de uitkomst vóór de animatie en rekent de ronde altijd af, ook als W.clear/W.play/de rush een fout gooit (rush-weergave wordt dan opgeruimd). Uitkomst en RNG-volgorde ongewijzigd. Foutpad zelf niet geforceerd getest.
- Geen RTP-wijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: zelfde afrekening-bij-animatiefout in de andere 3D-games nalopen; testhook die een animatiefout forceert; inzetveld 360px met 1000.
- Voor Nick: niets

## 2026-12-21
- Gevonden: rooktest basislijn 90 ok, 1 fout: PASS IT (toetsen), vermoedelijk vals alarm (Enter in de korte eindfase tussen twee rondes telt niet). SONAR 3D op 360px: "tap any clam to start" brak in vijf regels van één woord. Codecheck: in SONAR 3D, WOBBLE, GOOSE 63 en SNEAK liet een fout in een 3D-animatie de ronde vastlopen (inzet weg, knoppen dood).
- Gedaan: nieuw lib/guard.js om de 3D-wereld van die vier games: een animatiefout wordt gelogd en de ronde loopt gewoon door. tween (lib/stage.js) en de SNEAK-animaties melden een fout nu in plaats van eeuwig te wachten; de renderloop overleeft één mislukt frame. Bewezen met willekeurig geforceerde fouten (53 tot 255 per game): geen van de vier bleef hangen; WOBBLE zonder de beveiliging wel.
- Gedaan: SONAR 3D mobiel: voortgangsbalkje krijgt een eigen volle rij, tekst staat weer op één regel (screenshot bekeken).
- Gedaan: rooktest: controletoets in FREEZE, PASS IT en PEEK! krijgt tot 3 pogingen, tijdbudget toetsentest 60 s.
- Geen RTP-wijziging (geen engine, kans of uitbetaling aangeraakt). Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: guard.js in de overige 3D-games; foutentest vast in .routine.
- Voor Nick: niets

## 2026-12-22
- Gevonden: rooktest basislijn 91 ok, 0 fouten, screenshots netjes (LAST REEL play360 bekeken). Codecheck 3D-aanroepen: FREEZE, SKYLINE, PASS IT en LAST REEL hadden nog geen beveiliging tegen een animatiefout (ronde kon vastlopen, zoals 21 dec in de andere vier).
- Gedaan: lib/guard.js om de 3D-wereld van FREEZE, SKYLINE, PASS IT en LAST REEL. Alleen W.edgeX (pure rekensom) en W.buttons gebruiken een returnwaarde; die blijven ongewijzigd. Foutpad niet geforceerd getest.
- Geen RTP-wijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: foutentest (geforceerde animatiefouten) vast in check.sh voor alle 8 guard-games; codecheck peek.
- Voor Nick: niets

## 2026-12-23
- Gevonden: rooktest basislijn 91 ok, 0 fouten, PEEK! mob360 netjes. Codecheck PEEK!/Vault (ronde, cash-out, auto, verify) in orde; wel gooiden de ½- en 2×-knoppen de centen weg (7.50 halveren gaf 3 in plaats van 3.75), anders dan in alle andere games.
- Gedaan: PEEK!/Vault ½ en 2× rekenen in centen (minimaal 1, nooit boven saldo), gelijk aan de speelgoedgames.
- Geen RTP-wijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: ½/2× met centen opnemen in de toetsentest; codecheck sonar.
- Voor Nick: niets

## 2026-12-24
- Gevonden: rooktest basislijn 91 ok, 0 fouten. Codecheck SONAR: een snelle tweede tik op een tegel na mijn of cash-out veegde het resultaat meteen weg en startte een nieuwe duik met inzet (alleen de DIVE-knop had de 0,5 s wachttijd). Op 360px valt een kopknop half onder "Caught Games".
- Gedaan: SONAR tegeltik na rondeeinde krijgt dezelfde 0,5 s wachttijd als de DIVE-knop, zodat een dubbeltik geen ongewilde inzet plaatst.
- Geen RTP-wijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: kopbalk SONAR 360px; zelfde dubbeltik in SONAR 3D/SNEAK; codecheck sneak.
- Voor Nick: niets

## 2026-12-25
- Gevonden: op 360px lag de vaste "Caught Games"-knop over de kopknoppen van SONAR (HOW, FAIR, SOUND bijna onzichtbaar). Codecheck SNEAK en SONAR 3D op dubbeltik na rondeeinde: beide al in orde (SNEAK busy tot na reset, SONAR 3D 1,2 s wachttijd). Eerste eindrun: PASS IT (toetsen) vals alarm, herhaalde run schoon.
- Gedaan: SONAR mobiel: kopknoppen op een eigen rij onder het logo, naast de vaste terugknop (zoals SONAR 3D). Screenshot play360 bekeken.
- Geen RTP-wijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: andere games op 360px nalopen op dezelfde terugknop-overlap; PASS IT toetsentest nog robuuster; check.sh per game kunnen draaien.
- Voor Nick: niets

## 2026-12-26
- Gevonden: rooktest basislijn 91 ok, 0 fouten; play360-shots netjes. Terugknop-overlap zoals SONAR komt in de andere games niet voor (daar verborgen op mobiel). ½/2× houden overal centen. WOBBLE: tik na rondeeinde is in orde (phase over tot de nieuwe toren klaar is). Wel: FREEZE, WOBBLE, SKYLINE, PASS IT, GOOSE 63 en SNEAK telden de winst onafgerond bij het saldo op (stake × mult), waardoor saldo en getoonde winst na veel rondes een cent uit elkaar konden lopen.
- Gedaan: winst in die zes games afgerond op centen, gelijk aan SONAR, SONAR 3D en SQUISH JAR. Sim (500.000 rondes per inzet): RTP-effect onder 0,001%.
- Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: saldo-centen in LAST REEL/SQUISH nalopen; ½/2× met bal<1 (½ geeft 1 boven saldo); codecheck goose.
- Voor Nick: niets

## 2026-12-27
- Gevonden: rooktest basislijn 91 ok, 0 fouten; play360-shots GOOSE 63 en SKYLINE netjes. Codecheck GOOSE 63 (worp, val, ei, finish, cash-out, toetsen, ½/2×): geen bugs. ½ bij saldo onder 1 is onschuldig (start vult aan).
- Gedaan: SKYLINE en FREEZE schrijven knop- en wintekst alleen nog als die echt verandert (setH/setT), zodat ui() per frame de DOM niet steeds opnieuw opbouwt (backlogpunt).
- Geen RTP-wijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: zelfde setH in PASS IT-wintekst; codecheck freeze.
- Voor Nick: niets

## 2026-12-29
- Gevonden: rooktest drie keer: telkens 1 game met "Failed to fetch dynamically imported module" (SKYLINE, daarna SNEAK), wisselend per run; jsDelivr (three.js) reageerde traag (tot 1,7 s). Niets in die games gewijzigd. Codecheck PASS IT: frame-loop schreef wintekst (innerHTML) en vier statusteksten elk frame opnieuw.
- Gedaan: PASS IT setH/setT zoals SKYLINE/FREEZE: win, bigT, bigS en yhS alleen nog schrijven als de tekst verandert (backlogidee 27 dec). PASS IT in alle runs ok, play360 bekeken.
- Geen RTP-wijziging. Eindrun rooktest: 83 ok, 3 FOUT alleen SNEAK (CDN-laadfout, niet door deze wijziging).
- Idee voor later: three.js lokaal of retry in check.sh; codecheck freeze.
- Voor Nick: niets

## 2026-12-29 (nacht)
- Gevonden: rooktest basislijn zonder fouten; play360 FREEZE netjes. Codecheck FREEZE (join/leave, freeze, auto, max win, owl-crash, bots na tabsprong): geen bugs.
- Gedaan: check.sh probeert een screenshot opnieuw (max 3x) als de log "Failed to fetch dynamically imported module" toont (jsDelivr-hapering van gisteren gaf valse FOUT-en); blijft de fout, dan telt hij nog steeds.
- Geen RTP-wijziging, geen sitewijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: three.js lokaal hosten (sneller en geen CDN-afhankelijkheid); codecheck wobble.
- Voor Nick: niets

## 2026-12-30
- Gevonden: rooktest basislijn 91 ok, 0 fouten; play360 WOBBLE en PASS IT netjes. Codecheck WOBBLE (pull, val, cash-out, auto-cash bij max/geen blokken, toetsen, ½/2×, testhook): geen bugs. Backlogpunt renderloops PASS IT/SKYLINE/FREEZE/SONAR nagelopen: elk één rAF-keten die maar één keer start, geen verdubbeling bij tabwissel (punt geschrapt).
- Gedaan: PASS IT schrijft de statustekst "YOU ARE IN / NEXT ROUND" in de inzetfase alleen nog als die verandert (setT), het laatste DOM-schrijfwerk per frame in die loop.
- Geen RTP-wijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: three.js lokaal hosten; codecheck lastreel.
- Voor Nick: niets

## 2026-12-31
- Gevonden: rooktest basislijn zonder fouten; play360 LAST REEL netjes. Codecheck LAST REEL (spin, offer/double, countdown, free spins, cap, toetsen): geen functionele bugs, wel ronde-winst (baseWin+dblWin) en bonustotaal (win+bw) zonder afronding op centen (idee 26 dec).
- Gedaan: LAST REEL rondt die twee totalen af op centen (r2), zodat chip, lastWin en saldo exact gelijk lopen, zoals in de andere games.
- Geen RTP-wijziging (alleen float-afronding van al afgeronde bedragen). Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: codecheck squish; double-countdown pauzeren bij verborgen tabblad; three.js lokaal hosten.
- Voor Nick: niets

## 2027-01-01
- Gevonden: rooktest basislijn zonder fouten; play360 SQUISH JAR netjes. Codecheck SQUISH JAR (spin, rush, retrigger, cap, saldo-centen, fallback zonder WebGL): saldo loopt goed op centen. Wel: na de max-win-cap toonden merge-pops nog "+bedrag" terwijl die merges niets meer uitbetalen. Tweede run: 90 ok, 1 FOUT squish (mob) "Failed to fetch dynamically imported module" (jsDelivr-hapering, desk/mob360/play360 met dezelfde code ok).
- Gedaan: SQUISH JAR pop toont alleen nog het deel dat echt binnen de cap valt; voorbij de cap geen pop meer (geen belofte die niet betaald wordt).
- Geen RTP-wijziging (alleen weergave).
- Idee voor later: three.js lokaal hosten (CDN-flakes blijven terugkomen); double-countdown LAST REEL pauzeren bij verborgen tabblad; codecheck sonar3d.
- Voor Nick: niets

## 2027-01-02
- Gevonden: rooktest basislijn zonder fouten; play360 SONAR 3D netjes. Codecheck SONAR 3D: de NEW DIVE-knop (klik na cash-out of mijn) had geen wachttijd, dus een dubbelklik op CASH OUT veegde het resultaat direct weg (tegelklik had al 1,2 s, SONAR 2D 0,5 s sinds 27 nov).
- Gedaan: SONAR 3D NEW DIVE-knop negeert klikken binnen 0,5 s na het einde, gelijk aan SONAR (Enter/Space lopen via dezelfde knop).
- Geen RTP-wijziging. Eindrun rooktest: 91 ok, 0 fouten.
- Idee voor later: three.js lokaal hosten; codecheck index; double-countdown LAST REEL pauzeren bij verborgen tabblad.
- Voor Nick: niets
