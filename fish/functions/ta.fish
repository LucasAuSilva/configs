
function ta --description "Restore, attach or switch tmux sessions"
    set -l session $argv[1]
    set -l resurrect_dir "$HOME/.local/share/tmux/resurrect"
    set -l restore_script "$HOME/.config/tmux/plugins/tmux-resurrect/scripts/restore.sh"

    # Verify tmux installation
    if not command -q tmux
        echo "Error: tmux is not installed."
        return 1
    end

    # Initialize the server if necessary
    if not tmux list-sessions >/dev/null 2>&1
        echo "Starting tmux server..."

        tmux new-session -d -s 0
        or return 1

        # Restore only if a saved snapshot exists
        if test -x "$restore_script"; and test -s "$resurrect_dir/last"
            echo "Restoring saved tmux sessions..."

            tmux run-shell "$restore_script"
            or begin
                echo "Error: session restoration failed."
                return 1
            end

            # Verify the server survived restoration
            if not tmux list-sessions >/dev/null 2>&1
                echo "Error: tmux server stopped during restoration."
                return 1
            end
        end
    end

    # No arguments: open session selector
    if test -z "$session"
        if set -q TMUX
            tmux choose-tree -s
        else
            tmux attach-session \; choose-tree -s
        end
        return
    end

    # Create the requested session if necessary
    if not tmux has-session -t "=$session" 2>/dev/null
        echo "Creating session: $session"

        tmux new-session -d -s "$session" -c "$PWD"
        or return 1
    end

    # Switch or attach
    if set -q TMUX
        tmux switch-client -t "=$session"
    else
        tmux attach-session -t "=$session"
    end
end

