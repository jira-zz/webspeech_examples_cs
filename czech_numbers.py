from talon import Context, Module

mod = Module()
mod.list("czech_number", desc="Czech numbers 1-20")

cs_ctx = Context()
cs_ctx.matches = "language: cs"
cs_ctx.lists["user.czech_number"] = {
    "jedna": "1",
    "jeden": "1",
    "dva": "2",
    "dvě": "2",
    "tři": "3",
    "čtyři": "4",
    "pět": "5",
    "šest": "6",
    "sedm": "7",
    "osm": "8",
    "devět": "9",
    "deset": "10",
    "jedenáct": "11",
    "dvanáct": "12",
    "třináct": "13",
    "čtrnáct": "14",
    "patnáct": "15",
    "šestnáct": "16",
    "sedmnáct": "17",
    "osmnáct": "18",
    "devatenáct": "19",
    "dvacet": "20",
}


@cs_ctx.capture("user.czech_number", rule="{user.czech_number}")
def czech_number(m) -> int:
    return int(m.czech_number)
