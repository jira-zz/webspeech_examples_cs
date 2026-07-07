mode: dictation
language: en
-
command mode:
    mode.disable("dictation")
    mode.disable("user.english")
    mode.enable("command")

česky:
    mode.disable("user.english")
    mode.enable("user.czech")

<phrase>: insert("{phrase} ")
