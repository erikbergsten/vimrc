---
name: tmux-interaction
version: 1.0.0
description: interact with panels in the users tmux
metadata:
    opencode/slash: "true"
---

List pane IDs and their names:

    tmux list-panes -a -F '#{pane_id} #{@name}'

Capture a pane's visible output:

    tmux capture-pane -p -t %<id>

Run a command in a pane:

    tmux send-keys -t %<id> "echo hello world" Enter

Flag a pane to get the user's attention in the UI:

    tmux set-option -t %<id> -p @notification "yes"
