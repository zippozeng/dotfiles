if command -v eza > /dev/null
    alias ll "eza -l -g --icons"
    alias ls "eza --classify=auto --color --icons --group-directories-first --sort=extension -A"
    alias la "eza --classify=auto --color --icons --group-directories-first --sort=extension -a -l --octal-permissions --no-permissions"
    # alias tree "eza --tree --color --icons  -group-directories-first --sort=extension -a -l"
end