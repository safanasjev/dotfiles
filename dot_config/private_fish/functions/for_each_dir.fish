function for_each_dir --description 'Run a command in every immediate subdirectory'
    set -l quiet 0
    set -l parsing 1
    while test $parsing -eq 1 -a (count $argv) -gt 0
        switch $argv[1]
            case -q --quiet
                set quiet 1
                set -e argv[1]
            case --
                set -e argv[1]
                set parsing 0
            case '*'
                set parsing 0
        end
    end

    if not set -q argv[1]
        echo "usage: for_each_dir [-q|--quiet] <command> [args...]" >&2
        return 2
    end

    set -l start $PWD
    set -l failed 0
    for d in */
        cd ./$d
        or begin
            echo "for_each_dir: cannot enter $d" >&2
            set failed 1
            continue
        end

        if test $quiet -eq 0
            echo "==> $d" >&2
        end

        $argv
        or set failed 1

        cd $start
        or set failed 1
    end

    return $failed
end
