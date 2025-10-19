if command -v fzf > /dev/null
    if fzf --fish > /dev/null
        fzf --fish | source
    end

    set -g FZF_DEFAULT_COMMAND "fd --type f --color=always --hidden --follow --exclude .git --exclude node_modules"
end