from talon import Module, actions, cron

mod = Module()


@mod.action_class
class Actions:
    def czech_run_command(text: str):
        """Mimics the given text as spoken words, triggering whatever Talon command it matches"""
        words = text.split()

        def run():
            # switch to plain command mode so the mimicked words are parsed
            # against english command grammar instead of falling through to
            # the czech dictation catch-all <phrase> (which would just type
            # the words as literal text)
            actions.mode.disable("dictation")
            actions.mode.disable("user.czech")
            actions.mode.enable("command")
            try:
                actions.mimic(words)
            finally:
                actions.mode.disable("command")
                actions.mode.enable("dictation")
                actions.mode.enable("user.czech")

        cron.after("1ms", run)
