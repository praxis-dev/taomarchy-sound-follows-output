# taomarchy-sound-follows-output

One PipeWire client rule, `sound-follows-output.conf`, linked by `install.sh`
into `~/.config/pipewire/client.conf.d/`.

## Testing

A muted Qt player reproduces the fault without an app window:
a QML file with `MediaPlayer { audioOutput: AudioOutput { volume: 0 } }`
run with `QT_QPA_PLATFORM=offscreen /usr/lib/qt6/bin/qml file.qml`.
`pw-dump` shows its `node.target` and `node.dont-reconnect`; `pw-link -l`
shows where it plays.

Do not test by changing the default output with `wpctl set-default`,
`pactl set-default-sink` or the `default.configured.audio.sink` metadata:
WirePlumber saves every such choice in a history
(`~/.local/state/wireplumber/default-nodes`, the `.0`, `.1` lines) and from
then on prefers that output over newly plugged headphones. Plug a device in
or out instead, or clean the history after the test.
