if command -v starship > /dev/null
    if starship init fish > /dev/null
        starship init fish | source
    end
end