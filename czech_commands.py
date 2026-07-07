from talon import Module, actions

mod = Module()


@mod.action_class
class Actions:
    def czech_run_command(text: str):
        """Mimics the given text as spoken words, triggering whatever Talon command it matches"""
        actions.mimic(text.split())
