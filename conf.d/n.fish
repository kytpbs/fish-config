function n
    if test (count $argv) -gt 0
        nvim $argv
    else
        nvim .
    end
end
