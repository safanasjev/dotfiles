function remove_spaces --description 'Replace spaces with underscores in top-level filenames'
    for f in *
        set new (string replace -a ' ' '_' -- $f)
        test "$f" = "$new"
        and continue

        if test -e "$new" -o -L "$new"
            echo "remove_spaces: '$new' already exists, skipping '$f'" >&2
            continue
        end

        mv -- "$f" "$new"
    end
end
