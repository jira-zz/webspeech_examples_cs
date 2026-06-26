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

nový řádek:
    edit.line_insert_down()
    user.dictation_format_reset()

nový odstavec:
    edit.line_insert_down()
    edit.line_insert_down()
    user.dictation_format_reset()
