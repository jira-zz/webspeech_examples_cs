mode: dictation
language: cs
-

# ── Přepnutí režimu ──────────────────────────────────────────────────────────
(příkazový režim | Příkazový režim):
    mode.disable("dictation")
    mode.disable("user.czech")
    mode.enable("command")

(anglicky | anglický režim | přepni do angličtiny):
    mode.disable("user.czech")
    mode.enable("user.english")

# ── Psaní ────────────────────────────────────────────────────────────────────
<phrase>:                      insert("{phrase} ")
číslo {user.czech_number}:     insert("{czech_number} ")
příkaz <phrase>:               user.czech_run_command("{phrase}")
řekni <phrase>:                  user.czech_run_command("say {phrase}")

^tečka:                        insert(". ")
^otazník:                      insert("? ")
^vykřičník:                    insert("! ")
^čárka:                        insert(", ")
^(položka seznamu | bod seznamu): insert("* ")
^uppgift:                      insert("- [ ] ")

# ── Základní klávesy ─────────────────────────────────────────────────────────
mezera:                        key("space")
enter:                         key("enter")
tabulátor:                     key("tab")
escape:                        key("escape")
f {user.czech_number}:         key("f{czech_number}")

# ── Schránka ─────────────────────────────────────────────────────────────────
(kopíruj | kopírovat):         edit.copy()
(vlož | vložit):               edit.paste()
(vyjmi | vystřihni):           edit.cut()

(kopíruj vše do schránky | kopírovat vše do schránky | zkopíruj vše do schránky | kopíruj všechno do schránky | zkopíruj všechno do schránky):
    edit.select_all()
    edit.copy()
(vyjmi vše do schránky | vystřihni vše do schránky | vyjmi všechno do schránky | vystřihni všechno do schránky):
    edit.select_all()
    edit.cut()
(kopíruj řádek do schránky | zkopíruj řádek do schránky):
    edit.select_line()
    edit.copy()
(vyjmi řádek do schránky | vystřihni řádek do schránky):
    edit.select_line()
    edit.cut()

# ── Úpravy ───────────────────────────────────────────────────────────────────
(zpět | krok zpět):            edit.undo()
(znovu | krok znovu):          edit.redo()
(ulož | ulož soubor):          edit.save()
(vyber vše | označ vše):       edit.select_all()
(vymaž vše | smaž vše | vymaž všechno | smaž všechno): user.delete_all()

# ── Abeceda ──────────────────────────────────────────────────────────────────
písmeno {user.czech_letter}:  insert("{czech_letter}")
hláskuj <user.czech_letters>: insert("{czech_letters}")
(nápověda abeceda | pomoc abeceda): user.help_list("user.czech_letter")

# ── Znak ─────────────────────────────────────────────────────────────────────
(smaž | vymaž):                key("backspace")
(smaž doprava | vymaž doprava): key("delete")
mazec:                         key("delete")

# ── Slovo ────────────────────────────────────────────────────────────────────
(vyber slovo | označ slovo):   edit.select_word()
(smaž předchozí slovo | smaž předchozího slovo | vymaž předchozí slovo | vymaž předchozího slovo): key("ctrl-backspace")
(smaž následující slovo | smaž další slovo | smaž slovo | vymaž následující slovo | vymaž další slovo | vymaž slovo): key("ctrl-delete")
(smaž | vymaž) {user.czech_number} předchozí slova:  key("ctrl-backspace:{czech_number}")
(smaž | vymaž) {user.czech_number} následující slova: key("ctrl-delete:{czech_number}")

# ── Řádek ────────────────────────────────────────────────────────────────────
(začátek řádku | jdi na začátek):           edit.line_start()
(konec řádku | jdi na konec):               edit.line_end()
(vyber řádek | označ řádek):                edit.select_line()
(vyber na začátek řádku | vyber začátek řádku): edit.extend_line_start()
(vyber do konce řádku | vyber zbytek řádku):    edit.extend_line_end()
(smaž řádek | vymaž řádek):                edit.delete_line()
(smaž do konce řádku | vymaž do konce řádku | smaž zbytek řádku | vymaž zbytek řádku):
    edit.extend_line_end()
    edit.delete()
(smaž na začátek řádku | vymaž na začátek řádku | smaž začátek řádku | vymaž začátek řádku):
    edit.extend_line_start()
    edit.delete()
vyber {user.czech_number} řádků nahoru:    key("shift-up:{czech_number}")
vyber {user.czech_number} řádků dolů:      key("shift-down:{czech_number}")
(smaž | vymaž) {user.czech_number} řádků nahoru: key("shift-up:{czech_number} backspace")
(smaž | vymaž) {user.czech_number} řádků dolů:  key("shift-down:{czech_number} backspace")
^(odsaď | odsadit):                        edit.indent_more()
^(přisaď | přisadit):                      edit.indent_less()
nový řádek:
    edit.line_insert_down()
    user.dictation_format_reset()

# ── Odstavec ─────────────────────────────────────────────────────────────────
(vyber odstavec | označ odstavec):          edit.select_paragraph()
(smaž odstavec | vymaž odstavec | odstavec): edit.delete_paragraph()
(kopíruj odstavec | zkopíruj odstavec):    user.copy_paragraph()
(vyjmi odstavec | vystřihni odstavec):     user.cut_paragraph()
nový odstavec:
    edit.line_insert_down()
    edit.line_insert_down()
    user.dictation_format_reset()

# ── Snímek obrazovky ─────────────────────────────────────────────────────────
^snímek obrazovky$:                        user.screenshot()
^snímek obrazovky <user.czech_number>$:    user.screenshot(czech_number)
^snímek okna$:                             user.screenshot_window()
^snímek výběru$:                           user.screenshot_selection()
^snímek výběru do schránky$:               user.screenshot_selection_clip()
^nastavení snímků$:                        user.screenshot_settings()
^snímek obrazovky do schránky$:            user.screenshot_clipboard()
^snímek obrazovky <user.czech_number> do schránky$: user.screenshot_clipboard(czech_number)
^snímek okna do schránky$:                 user.screenshot_window_clipboard()

# ── Snímek oblasti ───────────────────────────────────────────────────────────
^snímek oblasti$:                          user.region_screenshot_start()
^snímek oblasti do schránky$:              user.region_screenshot_start_clip()
^zruš snímek oblasti$:                     user.region_screenshot_cancel()

# ── Opakování ────────────────────────────────────────────────────────────────
^(opakuj | zopakuj)$:                      core.repeat_command(1)
^(opakuj | zopakuj) <user.czech_number>$:  core.repeat_command(czech_number)
^(opakuj frázi | zopakuj frázi)$:          core.repeat_partial_phrase(1)
^(opakuj frázi | zopakuj frázi) <user.czech_number>$: core.repeat_partial_phrase(czech_number)

# ── Pohyb a hledání ──────────────────────────────────────────────────────────
^(slovo zpět | slovo vlevo)$:              edit.word_left()
^(slovo vpřed | slovo vpravo)$:            edit.word_right()
^(najdi | hledej)$:                        edit.find()
^(najdi další | další výskyt)$:            edit.find_next()

# ── Formátování ──────────────────────────────────────────────────────────────
{user.czech_formatter} <phrase>:           user.insert_formatted("{phrase}", czech_formatter)

# ── Různé ────────────────────────────────────────────────────────────────────
^(zdvojit výběr | klonuj výběr)$:          edit.selection_clone()
^(zdvojit řádek | klonuj řádek)$:          edit.line_clone()
^vlož beze stylu$:                         edit.paste_match_style()
^(střed řádku | doprostřed řádku)$:        user.line_middle()
^(stránka nahoru | posuň nahoru)$:         edit.page_up()
^(stránka dolů | posuň dolů)$:             edit.page_down()
^přibliž$:                                 edit.zoom_in()
^oddal$:                                   edit.zoom_out()
^(zoom reset | výchozí přiblížení)$:       edit.zoom_reset()
