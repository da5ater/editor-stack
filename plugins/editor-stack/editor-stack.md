# editor-stack configuration

One line per role. editor-mode reads this file at `~/.claude/editor-stack.md`. Delete a line to fall back to the default in editor-mode's Config section. A request can override any line for one job ("use dark for this one", "run the critic gate").

studio: ~/Personal/video-studio
format: 16:9 1920x1080 30fps
surface: warm light
video type: ask
intake owner: editor-mode
workflow owner: studio
look owner: motion-graphics
camera owner: cinematic-camera
qa owner: studio
script owner: mohamed
critic gate: off
critic rounds: 2
critic model: opus
session hook: on
