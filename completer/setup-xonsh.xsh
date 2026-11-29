# ============================================================================
# setup-xonsh.xsh - safely-named companion config for xonsh.
# Owns: completer function library + self-completion for `completer` itself.
# The carapace TAB fix already lives in .xonshrc (section 10) and stays there.
# Sourced by ONE guarded line at the end of .xonshrc (startup cost ~0).
# ============================================================================

# --- 1. Load the completer function library into the live xonsh context -----
_completer_lib = 'Z:/Projects/Completer/completer.xsh'
if os.path.isfile(_completer_lib):
    execx(open(_completer_lib).read(), 'exec', __xonsh__.ctx)

# --- 2. Self-completion for `completer`'s own arguments --------------------
try:
    from xonsh.completers.tools import contextual_command_completer_for

    _completer_verbs = [
        'list', 'update', 'alias', 'zoxide',
        'pwsh', 'powershell', 'bash', 'zsh', 'fish', 'sh', 'nu', 'xonsh',
        'elvish', 'cmd', 'tcsh', 'ksh', 'ion', 'oil', 'yash',
        'opencode', 'carapace', 'add', 'remove',
    ]

    @contextual_command_completer_for('completer')
    def _complete_own_completer(command):
        """Complete completer's own subcommands, shells and aliases."""
        return {v for v in _completer_verbs if v.startswith(command.prefix)}

    add_one_completer('completer-self', _complete_own_completer, 'start')
except Exception:
    pass  # self-completion is optional; never break startup
