from talon import Module, actions, cron

mod = Module()


@mod.action_class
class Actions:
    def czech_run_command(text: str):
        """Mimics the given text as spoken words, triggering whatever Talon command it matches"""
        words = text.split()
        cron.after("1ms", lambda: actions.mimic(words))
