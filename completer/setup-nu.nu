# ============================================================================
# setup-nu.nu - safely-named companion config for Nushell.
# Owns: carapace external-completer closure + completer library + self-completion.
# Sourced by ONE guarded line at the end of config.nu (startup cost ~0: only a
# closure assignment and a `source` of function definitions).
# ============================================================================

# --- 1. Native carapace external completer (the TAB fix) -------------------
# Documented at nushell.sh/book/custom_completions.html. The closure body runs
# only on Tab. Returning null falls back to Nushell's built-in file completion.
$env.config.completions.external.completer = {|place|
    if ($place.command | is-not-empty) and ((which carapace | is-not-empty)) {
        try {
            ^carapace $place.command.0 nushell ...$place.command | from json
        } catch {
            null
        }
    } else {
        null
    }
}

# --- 2. Load the completer function library --------------------------------
source 'Z:/Projects/Completer/completer.nu'

# --- 3. Self-completion is defined inside completer.nu via @complete --------
# (see nu-complete-completer there); no extra wiring needed here.
