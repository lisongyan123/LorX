# lor - argument completion for bash (Git Bash on Windows).
#
# GENERATED FILE. It is written by `crates/lor-cli/src/completion.rs` and compared against that
# generator, byte for byte, by `the_script_matches_its_generator`. A hand edit is a red test:
# change the generator instead, then `cargo test -p lor-cli --lib -- --ignored regenerate`.
#
# Installed by the MSI into C:\Program Files\Lorica\completion\, and sourced from Git Bash's
# etc\profile.d\lorica.sh behind a `[ -f ]` guard - so removing the product leaves the line inert
# rather than erroring at every shell start.
#
# IT NEVER RUNS `lor.exe`, AND IT RUNS NO OTHER PROGRAM EITHER. That second half is the one a later
# reader will want to undo. In Git Bash every external command is an MSYS fork: extracting one
# mount name with `tr | sed | grep | sed` measured 858 ms, and the same extraction with
# `${var#...}` parameter expansion measured 38 ms. So there is no `jq`, no `grep`, no `sed`, no
# `awk`, no `basename` and no `$( )` anywhere below - a command substitution forks a whole shell
# and would be the most expensive thing on this page. Globs, `case`, `[[ ]]` and parameter
# expansion only; `compgen` and `compopt` are bash builtins and cost nothing.
#
# FOUR RULES IT IS WRITTEN UNDER, because a completer runs synchronously on somebody's prompt and
# neither shell offers it a timeout:
#
#   1. No failure escapes. Every read is guarded and yields no candidates and no message, and the
#      function returns 0 whatever happened - a non-zero status out of a completion function
#      terminated the shell in a direct-call test under `set -e`.
#   2. It writes NOTHING. No cache, no log, no directory - and no here-string either, which bash
#      implements with a temporary file.
#   3. It blocks on nothing: no lock, no network, no waiting on another `lor`.
#   4. It degrades per completion. A record that will not parse costs its mount names, not the
#      sandbox list.
#
# One bash fact the guards below depend on: A GLOB OVER A MISSING DIRECTORY DOES NOT VANISH. It
# iterates once with the literal pattern still in it, so every loop tests what it was handed.

# ========================= generated from lor-cli's own tables =========================
_lorx_top_level='run exec ls stop rm template cp mount diagnose policy help'
_lorx_top_level_flags='--help -h --verbose --version -v'
_lorx_verbs='run exec ls stop rm template cp mount diagnose policy'

# The sub-verbs of a group, by group.
_lorx_subs_of() {
    case $1 in
        template) _lorx_subs='ls pull rm' ;;
        mount) _lorx_subs='ls add rm' ;;
        diagnose) _lorx_subs='ls show rm' ;;
        policy) _lorx_subs='ls show' ;;
        *) _lorx_subs='' ;;
    esac
}

# The flags of a context, by context key.
_lorx_flags_of() {
    case $1 in
        'run') _lorx_flags='-w --workspace --name --mount --template -m --memory --cpus --disk' ;;
        'exec') _lorx_flags='-it -d' ;;
        'ls') _lorx_flags='-a --all' ;;
        'stop') _lorx_flags='' ;;
        'rm') _lorx_flags='-y --yes' ;;
        'template ls') _lorx_flags='-a --all' ;;
        'template pull') _lorx_flags='' ;;
        'template rm') _lorx_flags='-f --force -y --yes --unused' ;;
        'cp') _lorx_flags='-r --recursive' ;;
        'mount ls') _lorx_flags='' ;;
        'mount add') _lorx_flags='--name' ;;
        'mount rm') _lorx_flags='-f --force -y --yes' ;;
        'diagnose') _lorx_flags='--logs --out --push --sandbox --all-sandboxes --format' ;;
        'diagnose ls') _lorx_flags='' ;;
        'diagnose show') _lorx_flags='--out' ;;
        'diagnose rm') _lorx_flags='--all -y --yes' ;;
        'policy ls') _lorx_flags='' ;;
        'policy show') _lorx_flags='' ;;
        'help') _lorx_flags='' ;;
        *) _lorx_flags='' ;;
    esac
}

# What a flag's value names, by context key and flag.
_lorx_value_kind_of() {
    case "$1 $2" in
        'run -w') _lorx_kind='directory' ;;
        'run --workspace') _lorx_kind='directory' ;;
        'run --name') _lorx_kind='opaque' ;;
        'run --mount') _lorx_kind='mount-spec' ;;
        'run --template') _lorx_kind='opaque' ;;
        'run -m') _lorx_kind='opaque' ;;
        'run --memory') _lorx_kind='opaque' ;;
        'run --cpus') _lorx_kind='opaque' ;;
        'run --disk') _lorx_kind='opaque' ;;
        'mount add --name') _lorx_kind='opaque' ;;
        'diagnose --out') _lorx_kind='directory' ;;
        'diagnose --sandbox') _lorx_kind='sandbox' ;;
        'diagnose --format') _lorx_kind='format' ;;
        'diagnose show --out') _lorx_kind='directory' ;;
        *) _lorx_kind='' ;;
    esac
}

# What each positional of a context names, in order, by context key.
_lorx_positionals_of() {
    case $1 in
        'run') _lorx_kinds='sandbox' ;;
        'exec') _lorx_kinds='sandbox' ;;
        'ls') _lorx_kinds='' ;;
        'stop') _lorx_kinds='sandbox' ;;
        'rm') _lorx_kinds='sandbox' ;;
        'template ls') _lorx_kinds='' ;;
        'template pull') _lorx_kinds='opaque' ;;
        'template rm') _lorx_kinds='template-selector' ;;
        'cp') _lorx_kinds='host-path copy-target' ;;
        'mount ls') _lorx_kinds='sandbox' ;;
        'mount add') _lorx_kinds='sandbox mount-spec' ;;
        'mount rm') _lorx_kinds='sandbox mount-name' ;;
        'diagnose') _lorx_kinds='' ;;
        'diagnose ls') _lorx_kinds='' ;;
        'diagnose show') _lorx_kinds='run-id' ;;
        'diagnose rm') _lorx_kinds='run-id' ;;
        'policy ls') _lorx_kinds='' ;;
        'policy show') _lorx_kinds='policy-name' ;;
        'help') _lorx_kinds='verb' ;;
        *) _lorx_kinds='' ;;
    esac
}

_lorx_tail_not_ours='exec'
# ================================ end generated ================================

# Where names live: LORICA_STATE_DIR, else %USERPROFILE%\.lorica - exactly `lor_id::state_root`.
# Sets _lorx_root and _lorx_bases; returns non-zero when there is nothing safe to read.
_lorx_roots() {
    if [[ -n ${LORICA_STATE_DIR:-} ]]; then
        _lorx_root=$LORICA_STATE_DIR
    elif [[ -n ${USERPROFILE:-} ]]; then
        _lorx_root=$USERPROFILE/.lorica
    else
        return 1
    fi
    # %USERPROFILE% arrives as `C:\Users\somebody`, and a backslash is an escape character to every
    # glob and every `[[ == ]]` below. Converted once, here; MSYS reads `C:/Users/...` fine.
    _lorx_root=${_lorx_root//\\//}

    # RULE: DO NOT ENUMERATE A STATE ROOT THAT MAY BE ON A NETWORK SHARE. On a fleet with roaming
    # profiles or folder redirection %USERPROFILE% can be one, and an SMB enumeration can block on
    # the prompt for as long as the server takes, with no way to interrupt it. A UNC root is refused
    # outright. A mapped drive letter is checked against /proc/mounts, which MSYS serves from memory
    # - reading it is a builtin `read` loop, not a fork - and which is the only oracle bash has here
    # without one.
    [[ $_lorx_root == //* ]] && return 1
    local drive=${_lorx_root%%/*} device mount fstype rest
    if [[ $drive == ?: && -r /proc/mounts ]]; then
        while read -r device mount fstype rest; do
            [[ $device == "$drive" ]] || continue
            case $fstype in cifs | smbfs | smb3 | nfs | nfs4) return 1 ;; esac
        done < /proc/mounts
    fi

    if [[ -n ${LORICA_BASE_DIR:-} ]]; then
        _lorx_bases=${LORICA_BASE_DIR//\\//}
    else
        _lorx_bases=$_lorx_root/bases
    fi
    return 0
}

# Every sandbox on this machine, appended to _lorx_words. No state filtering, deliberately: `rm`
# stops a running one and `run` and `exec` start a stopped one, so no verb rejects a sandbox for its
# state, and a completer that said otherwise would be a second copy of the verbs' semantics.
_lorx_add_sandboxes() {
    local dir
    [[ -d $_lorx_root/sandboxes ]] || return 0
    for dir in "$_lorx_root"/sandboxes/*/; do
        # A sandbox is a directory holding a readable record (`lor_id::META_FILE`); a directory with
        # a `lock` and an `audit/` and no record is what `lor rm` deliberately leaves behind.
        # This test is also what keeps an unmatched literal glob out of the list.
        [[ -f ${dir}meta.json ]] || continue
        dir=${dir%/}
        _lorx_words+=("${dir##*/}")
    done
    return 0
}

# The kept `lor diagnose` runs.
_lorx_add_run_ids() {
    local dir name
    [[ -d $_lorx_root/diagnostics ]] || return 0
    for dir in "$_lorx_root"/diagnostics/*/; do
        [[ -d $dir ]] || continue
        dir=${dir%/}
        name=${dir##*/}
        # The run id's own shape (`lor_id::is_valid_run_id`): eight digits, six digits, eight
        # lowercase hex. That is what skips a `<run id>.partial` structurally rather than by naming
        # the suffix - the same rule the store itself is built on.
        [[ $name == [0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]-[0-9][0-9][0-9][0-9][0-9][0-9]-[0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f][0-9a-f] ]] || continue
        _lorx_words+=("$name")
    done
    return 0
}

# `lor template rm` selectors: an agent name and a digest, both of them directory names in the base
# store (`<store>/<agent>/sha256-<hex>/`). The `<agent>:<tag>` forms live in `agents.json`, and
# reading them would be a JSON parse on the prompt for a selector `lor template ls` already prints.
_lorx_add_selectors() {
    local agent digest
    [[ -d $_lorx_bases ]] || return 0
    for agent in "$_lorx_bases"/*/; do
        [[ -d $agent ]] || continue
        agent=${agent%/}
        _lorx_words+=("${agent##*/}")
        for digest in "$agent"/sha256-*/; do
            [[ -d $digest ]] || continue
            digest=${digest%/}
            digest=${digest##*/}
            # `sha256-<hex>` on disk, because `:` is not legal in a Windows path component;
            # `sha256:<hex>` on the command line (`lor_id::base::digest_from_dir_name`).
            _lorx_words+=("sha256:${digest#sha256-}")
        done
    done
    return 0
}

# The mount names of one sandbox, out of its own record.
_lorx_add_mount_names() {
    local meta=$_lorx_root/sandboxes/$1/meta.json line value in_mounts=0
    [[ -n $1 ]] || return 0
    [[ -f $meta ]] || return 0
    # Parameter expansion only - see the header. The record is pretty-printed JSON and `"name"`
    # appears in it only inside `mounts`; the gate is here anyway, so a field added later cannot
    # silently become a mount name.
    while IFS= read -r line || [[ -n $line ]]; do
        case $line in
            *'"mounts"'*) in_mounts=1 ;;
        esac
        [[ $in_mounts == 1 ]] || continue
        case $line in
            *'"name":'*)
                value=${line#*'"name":'}
                value=${value#*'"'}
                value=${value%%'"'*}
                [[ -n $value ]] && _lorx_words+=("$value")
                ;;
        esac
    done < "$meta"
    return 0
}

# Directories only, and produced here rather than left to readline: bash's own fallback offers files
# too, and a file is never a workspace or a mount source. $1 is a prefix to keep in front of every
# candidate (`src=`, or empty); $2 is what has been typed after it.
_lorx_add_directories() {
    local dir
    for dir in "$2"*/; do
        [[ -d $dir ]] || continue
        _lorx_words+=("$1$dir")
    done
    _lorx_nospace=1
    return 0
}

_lorx_complete() {
    # Every name this function and its helpers touch is declared here. bash scopes dynamically, so
    # a `local` in this frame is what the helpers write into - and nothing of ours reaches the
    # user's shell, which is not our namespace to spend.
    local _lorx_root='' _lorx_bases='' _lorx_nospace=0
    local _lorx_subs='' _lorx_flags='' _lorx_kind='' _lorx_kinds=''
    local -a _lorx_words=() given=() seen=() words=() kinds=()
    local line rest word cur verb context_key sub_offset kind candidate trim eqtrim spec prefix
    local picked
    local i expect_value first_positional waiting_for_value wants_flag

    COMPREPLY=()

    # bash splits COMP_WORDS on COMP_WORDBREAKS, which contains `:` and `=` - so `api:/home` is
    # three words there and `src=C:/x` is four, and counting positionals off it would be wrong for
    # every value this completer offers. The line is re-split on whitespace instead, with parameter
    # expansion rather than `read -ra <<<`, because a here-string is a temporary FILE and this
    # script writes nothing.
    line=${COMP_LINE:0:$COMP_POINT}
    rest=$line
    while [[ -n $rest ]]; do
        rest=${rest#"${rest%%[! ]*}"}
        [[ -n $rest ]] || break
        word=${rest%%[ ]*}
        words+=("$word")
        rest=${rest#"$word"}
    done
    if [[ $line == *' ' || ${#words[@]} -eq 0 ]]; then
        cur=''
    else
        cur=${words[${#words[@]} - 1]}
        unset 'words[${#words[@]}-1]'
    fi
    for (( i = 1; i < ${#words[@]}; i++ )); do given+=("${words[i]}"); done

    _lorx_roots || return 0

    # A sub-verb is only ever the FIRST word after the group - what `parse_template`, `parse_mount`
    # and `parse_diagnose` all do. Reading it any other way would let `lor diagnose --sandbox ls`
    # name a sub-verb the parser would never see.
    verb=''
    [[ ${#given[@]} -gt 0 ]] && verb=${given[0]}
    context_key=$verb
    sub_offset=1
    _lorx_subs_of "$verb"
    if [[ -n $_lorx_subs && ${#given[@]} -gt 1 ]]; then
        case " $_lorx_subs " in
            *" ${given[1]} "*)
                context_key="$verb ${given[1]}"
                sub_offset=2
                ;;
        esac
    fi

    # `--` hands the rest of the line to somebody else - the agent, on `lor run`, and the guest's
    # command, on `lor exec`. `lor` has nothing to say about any of it, flags included.
    for word in "${given[@]}"; do
        [[ $word == '--' ]] && return 0
    done

    kind=''
    waiting_for_value=0
    first_positional=''

    # FLAGS STAND BEHIND A LEADING DASH, which is what git, docker and kubectl all do. `lor rm
    # <TAB>` used to answer `--yes  -y  claude-sandbox` and `lor run <TAB>` thirteen words of three
    # different kinds in one alphabetical blob. Reaching for a flag means typing the dash first, so
    # nothing is hidden from anybody who was looking at it.
    wants_flag=0
    [[ $cur == -* ]] && wants_flag=1

    if [[ ${#given[@]} -eq 0 ]]; then
        if [[ $wants_flag == 1 ]]; then
            _lorx_words=($_lorx_top_level_flags)
        else
            _lorx_words=($_lorx_top_level)
        fi
    else
        _lorx_value_kind_of "$context_key" "${given[${#given[@]} - 1]}"
        if [[ -n $_lorx_kind ]]; then
            kind=$_lorx_kind
            waiting_for_value=1
        elif [[ -n $_lorx_subs && ${#given[@]} -eq 1 ]]; then
            kind='sub-verb'
        else
            # How many of this context's positionals are already on the line: every word after the
            # verb (and its sub-verb) that is neither a flag nor a flag's value.
            expect_value=0
            for (( i = sub_offset; i < ${#given[@]}; i++ )); do
                word=${given[i]}
                if [[ $expect_value == 1 ]]; then
                    expect_value=0
                    continue
                fi
                if [[ ${#word} -gt 1 && $word == -* ]]; then
                    _lorx_value_kind_of "$context_key" "$word"
                    [[ -n $_lorx_kind ]] && expect_value=1
                    continue
                fi
                seen+=("$word")
            done
            [[ ${#seen[@]} -gt 0 ]] && first_positional=${seen[0]}
            _lorx_positionals_of "$context_key"
            if [[ -n $_lorx_kinds ]]; then
                kinds=($_lorx_kinds)
                [[ ${#seen[@]} -lt ${#kinds[@]} ]] && kind=${kinds[${#seen[@]}]}
            fi
            # Past this context's own positionals, where the rest of the line is somebody else's:
            # `lor exec api ls -<TAB>` must not offer `-it`, which is `lor`'s flag and would land
            # on somebody's `ls`.
            if [[ -z $kind ]]; then
                case " $_lorx_tail_not_ours " in
                    *" $context_key "*) return 0 ;;
                esac
            fi
        fi

        # A flag's VALUE is never a flag, whatever it starts with: `lor run --name -x` names a
        # sandbox `-x`, and offering `--memory` there would answer a question nobody asked.
        if [[ $waiting_for_value == 1 ]]; then
            wants_flag=0
        fi

        # Asking for a flag REPLACES what the position names rather than standing beside it.
        if [[ $wants_flag == 0 ]]; then
            case $kind in
                sub-verb) _lorx_words=($_lorx_subs) ;;
                sandbox) _lorx_add_sandboxes ;;
                verb) _lorx_words=($_lorx_verbs) ;;
                format) _lorx_words=(text ticket json) ;;
                policy-name) _lorx_words=(permitted-host-roots permitted-sandbox-roots) ;;
                run-id) _lorx_add_run_ids ;;
                template-selector) _lorx_add_selectors ;;
                mount-name) _lorx_add_mount_names "$first_positional" ;;
                copy-target)
                    _lorx_add_sandboxes
                    for (( i = 0; i < ${#_lorx_words[@]}; i++ )); do _lorx_words[i]="${_lorx_words[i]}:"; done
                    _lorx_nospace=1
                    ;;
                directory) _lorx_add_directories '' "$cur" ;;
                mount-spec)
                    # The HOST half completes to directories; everything after it is the guest's
                    # own path, which this machine cannot know. `src=` is the form no shell
                    # rewrites, so it is completed too - after that, a `:` past the drive letter or
                    # a `,` means the host half is finished and there is nothing more to offer.
                    spec=$cur
                    prefix=''
                    if [[ $spec == src=* ]]; then
                        prefix='src='
                        spec=${spec#src=}
                    fi
                    if [[ $spec != *,* ]] && { [[ ${#spec} -le 2 ]] || [[ ${spec:2} != *:* ]]; }; then
                        _lorx_add_directories "$prefix" "$spec"
                    fi
                    ;;
                # `opaque` is a memory size, a registry reference or a name to invent, and
                # `host-path` is `lor cp`'s source, where a FILE is the usual case - so both are
                # left to readline's own path completion, which `complete -o default` gives an
                # empty result.
                *) ;;
            esac
        fi

        # THE FLAG GATE. This context's flags are offered when the word asked for one, and on a
        # bare Tab only where the position names nothing else at all - `lor template ls <TAB>`,
        # whose context has no positional, and `lor rm <sandbox> <TAB>`, which is past the one name
        # it takes. A context whose only answer is its flags must still answer. `$kind` is empty
        # exactly in those places, so this reads the POSITION rather than counting what some
        # directory happened to hold. And a flag is never offered while one is waiting for its
        # value, where another flag is not what belongs.
        if [[ $waiting_for_value == 0 ]] && { [[ $wants_flag == 1 ]] || [[ -z $kind ]]; }; then
            _lorx_flags_of "$context_key"
            [[ -n $_lorx_flags ]] && _lorx_words+=($_lorx_flags)
        fi
    fi

    # The prefix filter is written out rather than handed to `compgen -W`, which re-expands every
    # word it is given: a candidate is a name read off somebody's disk, and it is matched, never
    # evaluated.
    #
    # De-duplicated, because two candidates can genuinely be the same word: `lor template rm` reads
    # one digest out of two agents' store entries, so the same selector arrives twice. A string of
    # what has been taken rather than an associative array - `declare -A` is bash 4, and this file
    # has to be sourceable wherever somebody puts it.
    picked=''
    for candidate in "${_lorx_words[@]}"; do
        [[ -n $candidate ]] || continue
        [[ $candidate == "$cur"* ]] || continue
        [[ $picked == *"|$candidate|"* ]] && continue
        picked="$picked|$candidate|"
        COMPREPLY+=("$candidate")
    done

    # bash decides for itself which stretch of the line a completion replaces, and it breaks the
    # word at COMP_WORDBREAKS - which holds `:` and `=`. So a candidate like `api:/home` has to be
    # handed back with everything up to bash's own boundary trimmed off, or it is inserted on top of
    # text that is already there. This is bash-completion's `__ltrim_colon_completions`, spelled
    # here because Git Bash does not necessarily have that package installed.
    trim=''
    if [[ $COMP_WORDBREAKS == *:* && $cur == *:* ]]; then trim=${cur%"${cur##*:}"}; fi
    if [[ $COMP_WORDBREAKS == *=* && $cur == *=* ]]; then
        eqtrim=${cur%"${cur##*=}"}
        [[ ${#eqtrim} -gt ${#trim} ]] && trim=$eqtrim
    fi
    if [[ -n $trim ]]; then
        for (( i = 0; i < ${#COMPREPLY[@]}; i++ )); do COMPREPLY[i]=${COMPREPLY[i]:${#trim}}; done
    fi

    # `2>/dev/null` because `compopt` refuses outside a real completion - which is exactly how a
    # test drives this function - and a diagnostic printed over somebody's prompt would be the one
    # visible failure this script is allowed none of.
    [[ $_lorx_nospace == 1 ]] && compopt -o nospace 2>/dev/null
    # NOTHING ASKS READLINE NOT TO SORT. Every position offers one population, where alphabetical
    # is what a reader of a list of names expects and is what bash gives for free. `compopt -o
    # nosort` was here for the one position that offered two - and that position offers one now.
    # RULE 1's last clause: whatever happened above, this function succeeds.
    return 0
}

# `-o default` is what leaves `lor cp <file>` and the command after `lor exec <sandbox>` to
# readline's own filename completion: this completer returns nothing there, deliberately, because a
# file is genuinely what belongs and this script has no better answer than the shell's.
complete -o default -F _lorx_complete lorx lorx.exe
