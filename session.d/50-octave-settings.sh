# 50-octave-settings.sh - run at the start of every session, before the
# desktop starts (app-novnc's session hooks).
#
# Octave's GUI keeps its settings in ~/.config/octave/octave-gui.ini, and with
# none it opens a first-run wizard. Under OSP's run profile the home is new
# every session, so the wizard would open every time. This writes the two
# settings the wizard would, when there is no settings file: the wizard
# skipped, and no connection to octave.org for its news at the start (compute
# nodes are often offline). A home that has its own file (a persistent home)
# keeps it.
_ini="$HOME/.config/octave/octave-gui.ini"
if [ ! -e "$_ini" ] && mkdir -p "${_ini%/*}" 2>/dev/null; then
    printf '%s\n' '[General]' 'global_skip_welcome_wizard=true' '' '[news]' 'allow_web_connection=false' \
        > "$_ini" 2>/dev/null || true
fi
