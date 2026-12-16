#!/bin/bash
# File              : .bashrc
# Author            : David Barcene <david.barcene@utp.ac.pa>
# Date              : 26.02.2026
# Last Modified Date: 16.12.2026
# Last Modified By  : David Barcene <dbarcene@indicasat.org.pa>
# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

#set -o vi	# Vi mode


# ================================================================================= #
#
# ALIASES AND FUNCTIONS 
#
# ================================================================================= #


#New cd
function cd() {
	new_directory="$*";
	if [ $# -eq 0 ]; then
		new_directory=${HOME};
	fi;
	builtin cd "${new_directory}" && ls --color --group-directories-first
}

alias df='df -h'            #  Prints available space in partitions
alias cp='cp -iv'
alias mv='mv -iv'
alias vimrc='vim ~/.vimrc'
alias bashrc='vim ~/.bashrc'
alias poweroff='systemctl poweroff'

alias baru='TERM=xterm-256color ssh dbarcene@baru'
alias chagres='TERM=xterm-256color ssh dbarcene@chagres-login'
alias iberogun='ssh david.barcene@192.68.3.10 -p 22'


# --------------------------------------------------------------------------------- #
# The 'ls' family 
# --------------------------------------------------------------------------------- #
# Add colors for filetype and  human-readable sizes by default on 'ls':
alias ls='ls -h --color --group-directories-first'
alias lx='ls -lXB'          #  Sort by extension.
alias lk='ls -lSr'          #  Sort by size, biggest last.
alias lt='ls -ltr'          #  Sort by date, most recent last.
alias lc='ls -ltcr'         #  Sort by/show change time,most recent last.
alias lu='ls -ltur'         #  Sort by/show access time,most recent last.
alias lh='ls -a | egrep "^\."' # Dotfiles

# The ubiquitous 'll': directories first, with alphanumeric sorting:
alias ll="ls -lv --color --group-directories-first"
alias lm='ll |more'         #  Pipe through 'more'
alias lr='ll -R'            #  Recursive ls.
alias la='ll -A'            #  Show hidden files.
alias lx='ll -X'            #  Sort by extension.

LS_COLORS=$LS_COLORS:'di=1;38;5;167:ex=38;5;214:' ; export LS_COLORS
# LS_COLORS=$LS_COLORS:'di=1;38;5;117:ex=38;5;214:' ; export LS_COLORS
. "$HOME/.cargo/env"

# --------------------------------------------------------------------------------- #
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
# __conda_setup="$('/opt/miniconda3/bin/conda' 'shell.bash' 'hook' 2> /dev/null)"
# if [ $? -eq 0 ]; then
#     eval "$__conda_setup"
# else
#     if [ -f "/opt/miniconda3/etc/profile.d/conda.sh" ]; then
#         . "/opt/miniconda3/etc/profile.d/conda.sh"
#     else
#         export PATH="/opt/miniconda3/bin:$PATH"
#     fi
# fi
# unset __conda_setup
# <<< conda initialize <<<
# Lazy-load conda: the real setup runs the first time you call `conda`
conda() {
    unset -f conda
    eval "$('/opt/miniconda3/bin/conda' 'shell.bash' 'hook' 2>/dev/null)"
    conda "$@"
}


eval "$(starship init bash)"
