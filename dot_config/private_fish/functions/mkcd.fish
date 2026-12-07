function mkcd --description 'Create a directory and change into it'
    set -l parents 0
    while test (count $argv) -gt 0
        switch $argv[1]
            case -p --parents
                set parents 1
                set -e argv[1]
            case --
                set -e argv[1]
                break
            case '*'
                break
        end
    end

    if test (count $argv) -ne 1
        echo "usage: mkcd [-p|--parents] DIR" >&2
        return 2
    end

    if test $parents -eq 1
        mkdir -p -- $argv[1]
    else
        mkdir -- $argv[1]
    end
    and cd -- $argv[1]
end
