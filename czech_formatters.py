from talon import Context, Module

mod = Module()
mod.list("czech_formatter", desc="Czech trigger words for text formatting styles")

cs_ctx = Context()
cs_ctx.matches = "language: cs"
cs_ctx.lists["user.czech_formatter"] = {
    "velbloud": "PRIVATE_CAMEL_CASE",
    "pascal": "PUBLIC_CAMEL_CASE",
    "podtržítka": "SNAKE_CASE",
    "spojovník": "DASH_SEPARATED",
    "velká písmena": "ALL_CAPS",
    "malá písmena": "ALL_LOWERCASE",
    "konstanta": "ALL_CAPS,SNAKE_CASE",
    "dvojité podtržítko": "DOUBLE_UNDERSCORE",
    "tečkovaně": "DOT_SEPARATED",
    "lomeno": "SLASH_SEPARATED",
    "bez mezer": "NO_SPACES",
    "dvojité uvozovky": "DOUBLE_QUOTED_STRING",
    "jednoduché uvozovky": "SINGLE_QUOTED_STRING",
}
