function fuck
    # Lazy-load thefuck on first call
    functions -e fuck
    thefuck --alias fuck | source
    fuck $argv
end
