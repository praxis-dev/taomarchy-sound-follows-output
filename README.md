# taomarchy-sound-follows-output

A playing app moves to the new sound output when the output changes: plug in
headphones in the middle of a movie and the sound goes to the headphones.

- Without it, apps built on Qt Multimedia (Omaview and other Qt video and
  music players) keep playing through the output that was active when they
  started playing. Headphones plugged in later stay silent and the speakers
  keep playing, until the file is opened again.
- With it, these apps follow the output like browsers and other apps do.
- The price: a Qt app in which you chose an output other than the system one
  plays through the system output.
- Recording and level meters are not touched.
- Made and tested on Omarchy 4.6.1, PipeWire 1.6.12, WirePlumber 0.5.19,
  Qt 6.12.1.

## Install

```bash
git clone https://github.com/praxis-dev/taomarchy-sound-follows-output ~/.local/share/taomarchy-sound-follows-output
~/.local/share/taomarchy-sound-follows-output/install.sh
```

It links one file into `~/.config/pipewire/client.conf.d/`. Restart the apps
that play sound; nothing else is restarted.

## Uninstall

```bash
~/.local/share/taomarchy-sound-follows-output/install.sh --remove
```

## How it works

Qt opens its PipeWire stream with a fixed target (`node.target`) and the mark
`node.dont-reconnect`, so WirePlumber leaves it where it is. The file is a
PipeWire client rule (`stream.rules`) that takes both off every playback
stream that has them.
