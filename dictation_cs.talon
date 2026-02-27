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


^tečka: ". "
^otazník: "? "
^vykřičník: "! "
^(položka seznamu | bod seznamu):  "* "
^uppgift:                   "- [ ] "

^(odsaď | odsadit):        edit.indent_more()
^(přisaď | přisadit ):     edit.indent_less()

nový řádek:
    edit.line_insert_down()
    user.dictation_format_reset()

nový odstavec:
    edit.line_insert_down()
    edit.line_insert_down()
    user.dictation_format_reset()
