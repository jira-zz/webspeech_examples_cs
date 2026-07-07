from talon import Context, Module

mod = Module()
mod.list("czech_letter", desc="Czech spelling alphabet (hláskovací abeceda)")

cs_ctx = Context()
cs_ctx.matches = "language: cs"
cs_ctx.lists["user.czech_letter"] = {
    "adam": "a",
    "dlouhé á": "á",
    "božena": "b",
    "cyril": "c",
    "čech": "č",
    "david": "d",
    "ďáblice": "ď",
    "emil": "e",
    "dlouhé é": "é",
    "e s háčkem": "ě",
    "františek": "f",
    "gustav": "g",
    "helena": "h",
    "chrudim": "ch",
    "ivan": "i",
    "dlouhé í": "í",
    "josef": "j",
    "karel": "k",
    "ludvík": "l",
    "marie": "m",
    "norbert": "n",
    "n s háčkem": "ň",
    "oto": "o",
    "dlouhé ó": "ó",
    "petr": "p",
    "quido": "q",
    "rudolf": "r",
    "řehoř": "ř",
    "svatopluk": "s",
    "šimon": "š",
    "tomáš": "t",
    "těšnov": "ť",
    "urban": "u",
    "dlouhé ú": "ú",
    "ů s kroužkem": "ů",
    "václav": "v",
    "dvojité vé": "w",
    "xaver": "x",
    "ypsilon": "y",
    "dlouhé ypsilon": "ý",
    "zuzana": "z",
    "žofie": "ž",
}


@cs_ctx.capture("user.czech_letter", rule="{user.czech_letter}")
def czech_letter(m) -> str:
    return m.czech_letter


@cs_ctx.capture("user.czech_letters", rule="{user.czech_letter}+")
def czech_letters(m) -> str:
    return "".join(m.czech_letter_list)
