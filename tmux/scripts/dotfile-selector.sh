#!/bin/bash

projects_ls=$(cd "$HOME/projects/" && ls -d */)
dotfiles_ls=$(cd "$HOME/projects/dotfiles" && ls -d */ && echo dotfiles/)

selected=$(comm -12 <(echo "$projects_ls" | sort) <(echo "$dotfiles_ls" | sort) | fzf)

echo $selected
