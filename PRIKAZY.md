# Český Talon — přehled příkazů

Platí v režimu `mode: dictation` + `language: cs` (soubor [dictation_cs.talon](dictation_cs.talon)).
Podpůrné seznamy/akce jsou v `czech_numbers.py`, `czech_letters.py`, `czech_formatters.py`, `czech_commands.py`.

Značení: `<číslo>` = libovolná česká číslovka 1–20 (`jedna`…`dvacet`), definováno v `czech_numbers.py`.
`^text$` znamená, že se musí vyslovit přesně tato fráze samostatně (nesmí být součást delší věty).

## Přepnutí režimu
| Řeknu | Stane se |
|---|---|
| `příkazový režim` | vypne diktování a čeští režim, zapne příkazový režim |
| `anglicky` / `anglický režim` / `přepni do angličtiny` | zůstane v diktování, ale přepne rozpoznávání na angličtinu |

Zpátky do češtiny: buď řekni česky `česky` (rozpoznává ho i anglický engine, ale méně
spolehlivě, protože poslouchá anglický model), nebo spolehlivěji anglicky `czech mode`
(vestavěný globální příkaz z [webspeech.talon](webspeech.talon), funguje pro libovolný jazyk).

## Psaní
| Řeknu | Stane se |
|---|---|
| *cokoliv jiného* | napíše se to jako text |
| `číslo <číslo>` | vloží číslici, např. „číslo pět" → `5` |
| `příkaz <fráze>` | „řekne" frázi Talonu (`mimic`) — spustí libovolný anglický Talon příkaz, aniž bys musel přepínat režim |
| `řekni <fráze>` | zkratka pro `příkaz say <fráze>` — vloží frázi jako text přes anglický příkaz `say <text>` (`command` režim), místo přímého vložení v češtině |
| `tečka` / `otazník` / `vykřičník` / `čárka` | vloží `.` `?` `!` `,` |
| `položka seznamu` / `bod seznamu` | vloží `* ` |
| `uppgift` | vloží `- [ ] ` (checkbox) |

## Základní klávesy
| Řeknu | Stane se |
|---|---|
| `mezera` / `enter` / `tabulátor` / `escape` | odpovídající klávesa |
| `f <číslo>` | funkční klávesa, např. „f pět" → F5 (podporuje f1–f20) |

## Schránka
| Řeknu | Stane se |
|---|---|
| `kopíruj` / `kopírovat` | zkopírovat |
| `vlož` / `vložit` | vložit |
| `vyjmi` / `vystřihni` | vyjmout |
| `kopíruj vše do schránky` / `kopíruj všechno do schránky` | zkopírovat celý dokument do schránky |
| `vyjmi vše do schránky` / `vystřihni všechno do schránky` | vyjmout celý dokument do schránky |
| `kopíruj řádek do schránky` / `zkopíruj řádek do schránky` | zkopírovat celý řádek do schránky |
| `vyjmi řádek do schránky` / `vystřihni řádek do schránky` | vyjmout celý řádek do schránky |

## Úpravy
| Řeknu | Stane se |
|---|---|
| `zpět` / `krok zpět` | undo |
| `znovu` / `krok znovu` | redo |
| `ulož` / `ulož soubor` | uložit |
| `vyber vše` / `označ vše` | vybrat vše |
| `vymaž vše` / `smaž vše` / `vymaž všechno` / `smaž všechno` | smazat celý dokument |

## Abeceda (hláskování)
Slova podle českého hláskovacího standardu (Adam, Božena, Cyril…), viz [czech_letters.py](czech_letters.py).

| Řeknu | Stane se |
|---|---|
| `písmeno <jméno>` | vloží jedno písmeno, např. „písmeno adam" → `a` |
| `hláskuj <jméno> <jméno> …` | vloží víc písmen za sebou, např. „hláskuj václav ludvík adam david ivan norbert" → `vladim` |
| `nápověda abeceda` / `pomoc abeceda` | zobrazí přehled celé abecedy (overlay) |

Kompletní tabulka slovo → písmeno: adam=a, dlouhé á=á, božena=b, cyril=c, čech=č, david=d, ďáblice=ď,
emil=e, dlouhé é=é, e s háčkem=ě, františek=f, gustav=g, helena=h, chrudim=ch, ivan=i, dlouhé í=í,
josef=j, karel=k, ludvík=l, marie=m, norbert=n, n s háčkem=ň, oto=o, dlouhé ó=ó, petr=p, quido=q,
rudolf=r, řehoř=ř, svatopluk=s, šimon=š, tomáš=t, těšnov=ť, urban=u, dlouhé ú=ú, ů s kroužkem=ů,
václav=v, dvojité vé=w, xaver=x, ypsilon=y, dlouhé ypsilon=ý, zuzana=z, žofie=ž.

## Znak
| Řeknu | Stane se |
|---|---|
| `smaž` | backspace |
| `smaž doprava` / `mazec` | delete |

## Slovo
| Řeknu | Stane se |
|---|---|
| `vyber slovo` / `označ slovo` | vybrat slovo |
| `smaž předchozí slovo` | smazat slovo vlevo |
| `smaž následující slovo` / `smaž další slovo` / `smaž slovo` | smazat slovo vpravo |
| `smaž <číslo> předchozí slova` | smazat N slov vlevo |
| `smaž <číslo> následující slova` | smazat N slov vpravo |
| `slovo zpět` / `slovo vlevo` | posunout kurzor o slovo vlevo (bez mazání/výběru) |
| `slovo vpřed` / `slovo vpravo` | posunout kurzor o slovo vpravo |

## Řádek
| Řeknu | Stane se |
|---|---|
| `začátek řádku` / `jdi na začátek` | na začátek řádku |
| `konec řádku` / `jdi na konec` | na konec řádku |
| `vyber řádek` / `označ řádek` | vybrat celý řádek |
| `vyber na začátek řádku` | vybrat od kurzoru na začátek řádku |
| `vyber do konce řádku` / `vyber zbytek řádku` | vybrat od kurzoru do konce řádku |
| `smaž řádek` / `vymaž řádek` | smazat celý řádek |
| `smaž do konce řádku` / `vymaž zbytek řádku` | smazat od kurzoru do konce řádku |
| `smaž na začátek řádku` / `vymaž začátek řádku` | smazat od kurzoru na začátek řádku |
| `vyber <číslo> řádků nahoru/dolů` | vybrat N řádků nahoru/dolů |
| `smaž <číslo> řádků nahoru/dolů` | smazat N řádků nahoru/dolů |
| `odsaď` / `odsadit` | zvětšit odsazení |
| `přisaď` / `přisadit` | zmenšit odsazení |
| `nový řádek` | nový řádek pod kurzorem |

## Odstavec
| Řeknu | Stane se |
|---|---|
| `vyber odstavec` / `označ odstavec` | vybrat odstavec |
| `smaž odstavec` / `odstavec` | smazat odstavec |
| `kopíruj odstavec` / `zkopíruj odstavec` | zkopírovat odstavec |
| `vyjmi odstavec` / `vystřihni odstavec` | vyjmout odstavec |
| `nový odstavec` | nový odstavec (2× enter) |

## Snímek obrazovky
| Řeknu | Stane se |
|---|---|
| `snímek obrazovky` | screenshot celé obrazovky → uloží do složky |
| `snímek obrazovky <číslo>` | screenshot konkrétního monitoru |
| `snímek okna` | screenshot aktivního okna |
| `snímek výběru` | screenshot výřezu (systémový nástroj) |
| `snímek výběru do schránky` | screenshot výřezu do schránky |
| `snímek obrazovky do schránky` | screenshot obrazovky do schránky |
| `snímek obrazovky <číslo> do schránky` | screenshot konkrétního monitoru do schránky |
| `snímek okna do schránky` | screenshot okna do schránky |
| `nastavení snímků` | otevře nastavení screenshotů (jen macOS) |
| `snímek oblasti` | zahájí dvouklikový výběr oblasti — klikni levým tlačítkem myši na dva protilehlé rohy, mezitím se kreslí živý náhled; výsledek se uloží do souboru |
| `snímek oblasti do schránky` | totéž jako `snímek oblasti`, ale výsledek se zkopíruje do schránky |
| `zruš snímek oblasti` | zruší právě probíhající výběr oblasti (lze i pravým klikem nebo klávesou escape) |

## Opakování
| Řeknu | Stane se |
|---|---|
| `opakuj` / `zopakuj` | zopakuje poslední hlasový příkaz |
| `opakuj <číslo>` / `zopakuj <číslo>` | zopakuje poslední příkaz N-krát |
| `opakuj frázi` / `zopakuj frázi` | znovu vloží poslední diktovanou frázi |
| `opakuj frázi <číslo>` / `zopakuj frázi <číslo>` | vloží poslední frázi N-krát |

## Pohyb a hledání
| Řeknu | Stane se |
|---|---|
| `najdi` / `hledej` | otevře hledání na stránce |
| `najdi další` / `další výskyt` | skočí na další výskyt |

## Formátování
Řekni klíčové slovo ze seznamu a za ním frázi — vloží se naformátovaná (viz [czech_formatters.py](czech_formatters.py)):

| Klíčové slovo | Styl | Příklad |
|---|---|---|
| `velbloud` | camelCase | „velbloud hello world" → `helloWorld` |
| `pascal` | PascalCase | „pascal hello world" → `HelloWorld` |
| `podtržítka` | snake_case | „podtržítka hello world" → `hello_world` |
| `spojovník` | kebab-case | „spojovník hello world" → `hello-world` |
| `velká písmena` | VŠECHNA VELKÁ | „velká písmena hello world" → `HELLO WORLD` |
| `malá písmena` | všechna malá | |
| `konstanta` | ALL_CAPS_SNAKE_CASE | „konstanta hello world" → `HELLO_WORLD` |
| `dvojité podtržítko` | __dunder__ | |
| `tečkovaně` | dot.separated | |
| `lomeno` | slash/separated | |
| `bez mezer` | bezmezer | |
| `dvojité uvozovky` | `"v uvozovkách"` | |
| `jednoduché uvozovky` | `'v uvozovkách'` | |

## Různé
| Řeknu | Stane se |
|---|---|
| `zdvojit výběr` / `klonuj výběr` | duplikovat výběr |
| `zdvojit řádek` / `klonuj řádek` | duplikovat řádek |
| `vlož beze stylu` | vložit ze schránky bez formátování |
| `střed řádku` / `doprostřed řádku` | kurzor doprostřed řádku |
| `stránka nahoru` / `posuň nahoru` | scroll nahoru |
| `stránka dolů` / `posuň dolů` | scroll dolů |
| `přibliž` / `oddal` | zoom in/out |
| `zoom reset` / `výchozí přiblížení` | reset zoomu |

---

## Známé limity
- `příkaz <fráze>` diktuje se pořád přes český rozpoznávač, takže anglická slova se musí přepsat foneticky
  dost přesně, aby `mimic()` trefil správný anglický Talon příkaz.
- `f <číslo>`, `snímek obrazovky <číslo>`, `opakuj <číslo>` atd. používají číslovky 1–20 (`czech_number`
  v `czech_numbers.py`) — vyšší čísla nejsou podporovaná.
