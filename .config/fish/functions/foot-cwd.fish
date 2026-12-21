#!/usr/bin/env fish

function foot-cwd --description "Launch foot in the active window's directory"
    set -l pid (hyprctl activewindow -j | jq -r '.pid')
    set -l cwd

    if test -n "$pid"; and test "$pid" -gt 0
        # In terminal emulators, foot doesn't update its own cwd when you `cd`.
        # We find the child process (the shell) to get the actual active directory.
        set -l target $pid
        set -l child (pgrep -P $pid 2>/dev/null | tail -n 1)

        if test -n "$child"
            set target $child
        end

        set cwd (readlink /proc/$target/cwd 2>/dev/null)
    end

    if test -d "$cwd"
        exec foot -D "$cwd"
    else
        exec foot
    end
end

# If the file is executed directly as a script (e.g. by Hyprland), run it.
# If it is being sourced / autoloaded by an interactive Fish session, do nothing.
if not string match -q -- "*from sourcing file*" (status)
    foot-cwd $argv
end

# foot-cwd
