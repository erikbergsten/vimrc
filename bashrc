export PS1="[\[\033[0;32m\]\$(date +%H:%M:%S)\[\033[0m\]] \[\033[0;34m\]\u@\h\[\033[0m\] \w\n$ "
export PROMPT_COMMAND="export PROMPT_COMMAND=echo"

alias r='source ~/.bashrc'

# use nvim as vim when it is installed
if command -v nvim >/dev/null 2>&1; then
  alias vim=nvim
  alias vims='nvim --listen /tmp/nvim.sock'
fi

# keep a stable agent socket path so persistent tmux sessions keep working
# after the original SSH session (and its agent socket) is gone
# skip when SSH_AUTH_SOCK is already the stable path: re-linking it to itself
# creates a symlink loop and ssh-add fails with "Too many levels of symbolic links"
if [ -n "$SSH_AUTH_SOCK" ] && [ "$SSH_AUTH_SOCK" != "$HOME/.ssh/agent_sock" ]; then
  mkdir -p ~/.ssh
  ln -sfn "$SSH_AUTH_SOCK" "$HOME/.ssh/agent_sock"
  export SSH_AUTH_SOCK="$HOME/.ssh/agent_sock"
fi

