#!/bin/bash
set -e

projects_ls=$(cd "$HOME/projects/" && ls -d */)
dotfiles_ls=$(cd "$HOME/projects/dotfiles" && ls -d */ && echo dotfiles/)

selected=$(comm -12 <(echo "$projects_ls" | sort) <(echo "$dotfiles_ls" | sort) | fzf)
selected=${selected%/}
full_path_of_selected_directory="$HOME/projects/${selected}"

session_already_exists=$(tmux list-sessions | grep $selected || true)

if [ "$session_already_exists" = "" ]; then
    cd $full_path_of_selected_directory

    tmux new-session -d -s $selected

    lazygit_window_name="lazygit"
    tmux new-window -t $selected: -n $lazygit_window_name
    tmux send-keys -t "$selected:$lazygit_window_name" "lazygit" C-m

    claude_window_name="claude"
    tmux new-window -t $selected: -n $claude_window_name
    tmux send-keys -t "$selected:$claude_window_name" 'claude' C-m

    tmux switch-client -t $selected:1
else
    tmux switch-client -t $selected:1
fi
