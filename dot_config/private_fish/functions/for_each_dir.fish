function for_each_dir --description 'Run a command in every subdirectory, recursively'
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
    set -l stack

    # Seed the stack with the immediate subdirectories. Symlinks are skipped
    # so they can't cause loops or visit the same tree twice.
    for d in ./*/
        set -l clean (string replace -r '/$' '' $d)
        test -L $clean
        and continue
        set -a stack $d
    end

    while set -q stack[1]
        set -l d $stack[1]
        set -e stack[1]
        set -l rel (string replace -r '^\./' '' $d)

        if test $quiet -eq 0
            echo "==> $rel" >&2
        end

        cd $start
        or begin
            echo "for_each_dir: cannot return to $start" >&2
            return 1
        end

        cd $d
        or begin
            echo "for_each_dir: cannot enter $rel" >&2
            set failed 1
            continue
        end

        # Add nested directories before running the command, while we are
        # still in this directory.
        for child in ./*/
            set -l clean (string replace -r '/$' '' $child)
            test -L $clean
            and continue
            set -p stack "$d"(string replace -r '^\./' '' $child)
        end

        $argv
        or set failed 1
    end

    cd $start
    or set failed 1

    return $failed
end
