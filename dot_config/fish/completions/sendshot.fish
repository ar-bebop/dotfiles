# Completions for sendshot (~/.local/bin/sendshot)

# True while no host has been given yet (the argument of -f/--file is not a host)
function __sendshot_needs_host
    set -l skip 0
    for t in (commandline -xpc)[2..]
        if test $skip = 1
            set skip 0
            continue
        end
        switch $t
            case -f --file
                set skip 1
            case '-*'
            case '*'
                return 1
        end
    end
    test $skip = 0
end

# Hosts ssh knows (ssh configs with Includes, known_hosts, /etc/hosts), the remembered one first
function __sendshot_hosts
    set -l state_dir ~/.local/state
    set -q XDG_STATE_HOME; and set state_dir $XDG_STATE_HOME
    set -l last
    test -r $state_dir/sendshot/host; and read last <$state_dir/sendshot/host
    test -n "$last"; and printf '%s\tlast used\n' $last
    __fish_print_hostnames | sort -u | string match -v -- "$last"
end

complete -c sendshot -f
# -k keeps the remembered host on top
complete -c sendshot -k -n __sendshot_needs_host -a '(__sendshot_hosts)'
complete -c sendshot -s f -l file -r -F -d 'Send this PNG instead of the clipboard (- for stdin)'
complete -c sendshot -s p -l path -d 'Also copy the remote path to the clipboard'
complete -c sendshot -s h -l help -d 'Show usage and the remembered host'
