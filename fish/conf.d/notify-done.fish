# Notify when a command over 5s ends while another app is in front.
# Replaces franciscolourenco/done, which ran lsappinfo twice at startup and before every command.
status is-interactive; or exit

function __notify_done_start --on-event fish_preexec
    # The shell never changes app: remember the terminal's app once, on the first command
    set -q __notify_done_terminal; or set -g __notify_done_terminal (lsappinfo front)
end

function __notify_done_end --on-event fish_postexec
    set -l exit_status $status
    test "$CMD_DURATION" -gt 5000; or return
    string match -qr -- '^git (?!push|pull|fetch)' $argv[1]; and return
    test (lsappinfo front) = "$__notify_done_terminal"; and return

    set -l secs (math -s0 $CMD_DURATION / 1000)
    set -l duration {$secs}s
    test $secs -ge 60; and set duration (math -s0 $secs / 60)"m "(math $secs % 60)s
    set -l title "Done in $duration"
    test $exit_status -ne 0; and set title "Failed ($exit_status) after $duration"
    set -l message (string replace -r "^$HOME" "~" -- $PWD)"/ $argv[1]"
    osascript -e "display notification \"$(string replace -a '"' '\"' -- $message)\" with title \"$title\" sound name \"Glass\""
end
