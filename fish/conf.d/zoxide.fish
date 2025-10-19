if command -v zoxide > /dev/null
    if zoxide init fish > /dev/null
        zoxide init --cmd cd fish | source
    end
end