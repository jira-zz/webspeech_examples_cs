mode: dictation
language: cs
-
příkazový režim:
    mode.disable("dictation")
    mode.disable("user.czech")
    mode.enable("command")

Příkazový režim:
    mode.disable("dictation")
    mode.disable("user.czech")
    mode.enable("command")

<phrase>: insert("{phrase} ")

smaž doprava : key("delete")
smaž : key("backspace")
mazec : key("delete")
(smaž předchozí slovo | smaž předchozího slovo) : key("ctrl-backspace")
(smaž následující slovo | smaž další slovo | smaž slovo) : key("ctrl-delete")
smaž {number} předchozí slova : key("ctrl-backspace:{number}")
smaž {number} následující slova : key("ctrl-delete:{number}")
mezera : key("space")
enter : key("enter")
tabulátor : key("tab")
escape : key("escape")

(kopíruj | kopírovat) : edit.copy()
(vlož | vložit) : edit.paste()
(vyjmi | vystřihni) : edit.cut()

(zpět | krok zpět) : edit.undo()
(znovu | krok znovu) : edit.redo()

(vyber vše | označ vše) : edit.select_all()
(ulož | ulož soubor) : edit.save()

číslo {number} : insert("{number} ")
příkaz {command} : user.execute_command("{command}")

^tečka: insert(". ")
^otazník: insert("? ")
^vykřičník: insert("! ")
^čárka: insert(", ")

^(položka seznamu | bod seznamu):  insert("* ")
^uppgift:                   insert("- [ ] ")

^(odsaď | odsadit):        edit.indent_more()
^(přisaď | přisadit ):     edit.indent_less()

(vyber řádek | označ řádek): edit.select_line()
(vyber slovo | označ slovo): edit.select_word()
(vyber do konce řádku | vyber zbytek řádku): edit.extend_line_end()
(vyber na začátek řádku | vyber začátek řádku): edit.extend_line_start()

(konec řádku | jdi na konec): edit.line_end()
(začátek řádku | jdi na začátek): edit.line_start()
(smaž řádek | vymaž řádek): edit.delete_line()

(vyber odstavec | označ odstavec): edit.select_paragraph()
(smaž odstavec | vymaž odstavec): edit.delete_paragraph()
(kopíruj odstavec | zkopíruj odstavec): user.copy_paragraph()
(vyjmi odstavec | vystřihni odstavec): user.cut_paragraph()

vyber {number} řádků nahoru: key("shift-up:{number}")
vyber {number} řádků dolů:   key("shift-down:{number}")
smaž {number} řádků nahoru:  key("shift-up:{number} backspace")
smaž {number} řádků dolů:    key("shift-down:{number} backspace")

nový řádek:
    edit.line_insert_down()
    user.dictation_format_reset()

nový odstavec:
    edit.line_insert_down()
    edit.line_insert_down()
    user.dictation_format_reset()
