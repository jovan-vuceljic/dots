#!/bin/sh
# dunst `script` for the [kitty_alert] rule: a short chime for kitty's desktop notifications.
# Those are agent alerts: tuios on vibetuis sends OSC 9 over ssh, kitty turns it into a
# notification here. The terminal bell stays silent (enable_audio_bell no), so the shell's
# backspace beep does not come back. First sound file and player found wins; silent otherwise.
for f in \
    /usr/share/sounds/freedesktop/stereo/message-new-instant.oga \
    /usr/share/sounds/freedesktop/stereo/message.oga \
    /usr/share/sounds/ocean/stereo/message-new-instant.oga \
    /usr/share/sounds/oxygen/stereo/message-new-instant.ogg; do
    [ -f "$f" ] || continue
    for p in pw-play paplay; do
        command -v "$p" >/dev/null 2>&1 && exec "$p" "$f"
    done
done
command -v canberra-gtk-play >/dev/null 2>&1 && exec canberra-gtk-play -i message-new-instant
exit 0
