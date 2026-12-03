#!/bin/bash

projects_ls=$(cd "$HOME/projects/" && ls -d */)
dotfiles_ls=$(cd "$HOME/projects/dotfiles" && ls -d */ && echo dotfiles/)

selected=$(comm -12 <(echo "$projects_ls" | sort) <(echo "$dotfiles_ls" | sort) | fzf)
selected=${selected%/}

session_already_exists=$(tmux list-sessions | grep $selected || true)
if [ "$session_already_exists" = "" ]; then
    tmux switch-client -t $selected:1
else
    tmux new-session -d -s $selected
    tmux switch-client -t $selected:1
fi
