#!/usr/bin/env fish
#
# Drift detection: compare fish completions against actual `agy --help` output.
#
# Requires: agy CLI in PATH
#
# Note: This script sources the completion file and registers completions
# in the running shell. Run as `fish scripts/drift-check.fish` (subprocess)
# rather than `source scripts/drift-check.fish` in an interactive session.
#
# Exit codes:
#   0 - No drift detected (or only hidden-command INFO)
#   1 - Drift detected (completions missing something from --help)
#   2 - agy CLI not available

set -l script_dir (status dirname)
set -l repo_root (builtin realpath "$script_dir/..")
set -l completion_file "$repo_root/completions/agy.fish"

# --- Prerequisites -----------------------------------------------------------

if not command -q agy
    echo "ERROR: agy CLI not found in PATH"
    exit 2
end

if not test -f "$completion_file"
    echo "ERROR: Completion file not found: $completion_file"
    exit 1
end

# Isolate completion path so drift check tests local completions
set -g fish_complete_path "$repo_root/completions"

source "$completion_file"

set -l drift 0
set -l warnings 0

# --- Helpers ------------------------------------------------------------------

# Parse subcommands from a help output.
# Reads stdin, prints one subcommand per line.
# Deduplicates subcommands with identical descriptions and hides aliases.
function __drift_parse_subcmds
    set -l in_commands 0
    set -l seen_descs
    while read -l line
        if string match -q "*Available subcommands:*" -- $line; or string match -q "*Commands:*" -- $line; or string match -q "*Subcommands:*" -- $line
            set in_commands 1
            continue
        end
        if test $in_commands -eq 1
            if test -z (string trim -- $line)
                set in_commands 0
                continue
            end
            set -l cmd (string match -rg '^\s{2,4}([a-z][-a-z0-9]*)' -- $line)
            if test -n "$cmd"
                # Skip "help" if listed as a command
                string match -q help -- $cmd; and continue

                # Extract description if present
                set -l desc (string match -rg '^\s{2,4}[a-z][-a-z0-9]*(?:\s+\[[^\]]*\])?\s+(.*)' -- $line)
                if test -n "$desc"
                    # Skip aliases: marked "Alias for ..." or duplicate description (only show first)
                    if string match -qr '^Alias for' -- $desc
                        continue
                    end
                    if contains -- "$desc" $seen_descs
                        continue
                    end
                    set -a seen_descs "$desc"
                end

                echo $cmd
            end
        end
    end
end

# Parse long flags from a help output.
function __drift_parse_flags
    while read -l line
        if string match -qr '^\s+-' -- $line; or string match -qr '\[--[a-zA-Z]' -- $line
            for flag in (string match -rga -- '--([a-zA-Z][-_a-zA-Z0-9]*)' $line)
                set -l clean (string replace -r '^--' '' -- $flag)
                if test -n "$clean"
                    echo $clean
                end
            end
        end
    end | sort -u
end

# Extract completion words from `complete -C` output (strip tab+description).
function __drift_completion_words
    complete -C "$argv[1]" 2>/dev/null | string replace -r '\t.*' ''
end

# --- Test 1: Top-level subcommands -------------------------------------------

echo "Drift check: top-level subcommands"

set -l help_subcmds (agy --help 2>&1 | __drift_parse_subcmds | sort -u)
set -l comp_subcmds (__drift_completion_words "agy " | string match -rv '^-' | sort -u)

# Check: every help subcommand should appear in completions
for cmd in $help_subcmds
    if not contains -- $cmd $comp_subcmds
        echo "  MISSING in completions: $cmd"
        set drift 1
    end
end

# Check: every completion subcommand should appear in help
for cmd in $comp_subcmds
    if not contains -- $cmd $help_subcmds
        # Allow 'help' subcommand which is standard in agy
        if test "$cmd" = help
            continue
        end
        echo "  WARN: in completions but not in --help: $cmd"
        set warnings (math $warnings + 1)
    end
end

if test $drift -eq 0 -a $warnings -eq 0
    echo "  OK"
end

# --- Test 2: Top-level flags -------------------------------------------------

echo "Drift check: top-level flags"

set -l help_flags (agy --help 2>&1 | __drift_parse_flags)
set -l comp_flags (__drift_completion_words "agy -" | string match -rg '^--(.*)')

set -l flag_drift 0
for flag in $help_flags
    if not contains -- $flag $comp_flags
        echo "  MISSING in completions: --$flag"
        set flag_drift 1
    end
end

# Check short flags
set -l help_short (agy --help 2>&1 | string match -rg '^\s+-([a-zA-Z])\b' | sort -u)
set -l comp_short (__drift_completion_words "agy -" | string match -rg '^-([a-zA-Z])$' | sort -u)
for sflag in $help_short
    if not contains -- $sflag $comp_short
        echo "  MISSING short flag in completions: -$sflag"
        set flag_drift 1
    end
end

if test $flag_drift -eq 0
    echo "  OK"
else
    set drift (math "$drift + $flag_drift")
end

# --- Test 3: Subcommand trees ------------------------------------------------

set -l subcmd_checks conversations mcp plugin plugins remote-control server

for subcmd in $subcmd_checks
    echo "Drift check: $subcmd subcommands"

    set -l sub_help_cmds (agy $subcmd --help 2>&1 | __drift_parse_subcmds | sort -u)
    set -l sub_comp_cmds (__drift_completion_words "agy $subcmd " | string match -rv '^-' | sort -u)

    set -l test_drift 0
    set -l test_warnings 0

    for cmd in $sub_help_cmds
        if not contains -- $cmd $sub_comp_cmds
            echo "  MISSING in completions: agy $subcmd $cmd"
            set test_drift 1
        end
    end

    for cmd in $sub_comp_cmds
        if not contains -- $cmd $sub_help_cmds
            if test "$cmd" = help
                continue
            end
            echo "  WARN: in completions but not in help: agy $subcmd $cmd"
            set test_warnings (math $test_warnings + 1)
        end
    end

    if test $test_drift -eq 0 -a $test_warnings -eq 0
        echo "  OK"
    end

    set drift (math "$drift + $test_drift")
    set warnings (math "$warnings + $test_warnings")
end

# --- Test 4: Subcommand flags ------------------------------------------------

set -l flag_checks \
    acp \
    agent \
    agents \
    agentview \
    changelog \
    "conversations clean" \
    "conversations compact" \
    "conversations list" \
    install \
    login \
    logout \
    "mcp add" \
    "mcp disable" \
    "mcp enable" \
    "mcp list" \
    "mcp remove" \
    mic-serve \
    models \
    "plugin validate" \
    "plugins validate" \
    "remote-control pair" \
    "remote-control start" \
    "remote-control status" \
    "remote-control stop" \
    "remote-control unpair" \
    "server restart" \
    "server run" \
    "server start" \
    "server status" \
    "server stop" \
    update \
    usage

for subcmd in $flag_checks
    echo "Drift check: $subcmd flags"

    set -l subcmd_parts (string split " " -- $subcmd)
    set -l sub_help_flags (agy $subcmd_parts --help 2>&1 | __drift_parse_flags)
    set -l sub_comp_flags (__drift_completion_words "agy $subcmd -" | string match -rg '^--(.*)')

    set -l test_drift 0

    for flag in $sub_help_flags
        if not contains -- $flag $sub_comp_flags
            # Skip -h/--help as it's universally added
            test "$flag" = help; and continue
            echo "  MISSING in completions: agy $subcmd --$flag"
            set test_drift 1
        end
    end

    # Isolation check: completions should not contain extra flags not present in help (e.g. root flag leakage)
    for flag in $sub_comp_flags
        if not contains -- $flag $sub_help_flags
            test "$flag" = help; and continue
            echo "  EXTRA/LEAKED in completions: agy $subcmd --$flag"
            set test_drift 1
        end
    end

    # Check short flags if present in help
    set -l sub_help_short (agy $subcmd_parts --help 2>&1 | string match -rg '^\s+-([a-zA-Z])\b' | sort -u)
    if test (count $sub_help_short) -gt 0
        set -l sub_comp_short (__drift_completion_words "agy $subcmd -" | string match -rg '^-([a-zA-Z])$' | sort -u)
        for sflag in $sub_help_short
            if not contains -- $sflag $sub_comp_short
                echo "  MISSING short flag in completions: agy $subcmd -$sflag"
                set test_drift 1
            end
        end
    end

    if test $test_drift -eq 0
        echo "  OK"
    end

    set drift (math "$drift + $test_drift")
end

echo "Drift check: plugin subcommand flag isolation"
set -l plugin_iso_drift 0
for pcmd in plugin plugins
    set -l list_flags (__drift_completion_words "agy $pcmd list -" | string match -rg '^(-.*)' | sort -u)
    if not contains -- --json $list_flags
        echo "  MISSING in completions: agy $pcmd list --json"
        set plugin_iso_drift 1
    end
    for flag in $list_flags
        if test "$flag" != --json
            echo "  EXTRA/LEAKED in completions: agy $pcmd list $flag"
            set plugin_iso_drift 1
        end
    end

    set -l import_flags (__drift_completion_words "agy $pcmd import -" | string match -rg '^(-.*)' | sort -u)
    if not contains -- --force $import_flags
        echo "  MISSING in completions: agy $pcmd import --force"
        set plugin_iso_drift 1
    end
    for flag in $import_flags
        if test "$flag" != --force
            echo "  EXTRA/LEAKED in completions: agy $pcmd import $flag"
            set plugin_iso_drift 1
        end
    end

    set -l install_flags (__drift_completion_words "agy $pcmd install -" | string match -rg '^(-.*)' | sort -u)
    for flag in $install_flags
        echo "  EXTRA/LEAKED in completions: agy $pcmd install $flag"
        set plugin_iso_drift 1
    end
end
if test $plugin_iso_drift -eq 0
    echo "  OK"
end
set drift (math "$drift + $plugin_iso_drift")

# --- Test 5: Cache and marketplace directory health --------------------------

echo "Drift check: cache & marketplace directory resolution"

set -l resolved_cache (__fish_agy_cache_dir)
if test -z "$resolved_cache"; or not test -d "$resolved_cache"
    echo "  WARN: agy cache directory not found or unresolvable by __fish_agy_cache_dir"
    set warnings (math $warnings + 1)
else
    set -l mp_dirs (__fish_agy_marketplace_dirs)
    if test (count $mp_dirs) -eq 0
        echo "  WARN: No marketplace directories found under $resolved_cache"
        set warnings (math $warnings + 1)
    else
        echo "  OK"
    end
end

# --- Test 6: Model suggestions drift check -----------------------------------

echo "Drift check: model suggestions"

set -l cli_model_lines (agy models 2>/dev/null | string trim)
set -l cli_models
set -l cli_model_descs
for line in $cli_model_lines
    set -l m (string match -r '^([a-z0-9\.\-]+)\s+(.+)$' -- $line)
    if test (count $m) -ge 3
        set -a cli_models $m[2]
        set -a cli_model_descs (string trim -- $m[3])
    end
end

if test (count $cli_models) -gt 0
    set -l raw_comp_models (complete -C "agy --model " 2>/dev/null)
    set -l comp_models (printf '%s\n' $raw_comp_models | string replace -r '\t.*' '' | sort -u)
    set -l model_drift 0
    set -l model_warnings 0
    for i in (seq (count $cli_models))
        set -l m $cli_models[$i]
        set -l expected_desc $cli_model_descs[$i]
        if not contains -- $m $comp_models
            echo "  MISSING model in completions: $m"
            set model_drift 1
        else
            set -l escaped_m (string escape --style=regex -- $m)
            set -l comp_entry (string match -r "^$escaped_m\t(.*)\$" -- $raw_comp_models)
            if test (count $comp_entry) -ge 2
                set -l actual_desc (string trim -- $comp_entry[2])
                if test "$actual_desc" != "$expected_desc"
                    echo "  MISMATCHED model description in completions: $m (expected '$expected_desc', got '$actual_desc')"
                    set model_drift 1
                end
            else
                echo "  MISMATCHED model description in completions: $m (expected '$expected_desc', got '')"
                set model_drift 1
            end
        end
    end
    for m in $comp_models
        if not contains -- $m $cli_models
            echo "  WARN: model in completions but not in agy models: $m"
            set model_warnings (math $model_warnings + 1)
        end
    end
    if test $model_drift -eq 0 -a $model_warnings -eq 0
        echo "  OK"
    end
    set drift (math "$drift + $model_drift")
    set warnings (math "$warnings + $model_warnings")
else
    echo "  SKIPPED (agy models returned no output)"
end

# --- Test 7: Alias wrapper and parity drift check ---------------------------

echo "Drift check: alias wrapper and parity"

set -l agy_root_cmds (__drift_completion_words "agy " | sort -u)
set -l antigravity_root_cmds (__drift_completion_words "antigravity " | sort -u)
set -l alias_drift 0

if test "$agy_root_cmds" != "$antigravity_root_cmds"
    echo "  MISSING or mismatched subcommands in antigravity alias wrapper"
    set alias_drift 1
end

set -l agy_root_flags (__drift_completion_words "agy -" | sort -u)
set -l antigravity_root_flags (__drift_completion_words "antigravity -" | sort -u)
if test "$agy_root_flags" != "$antigravity_root_flags"
    echo "  MISSING or mismatched flags in antigravity alias wrapper"
    set alias_drift 1
end

set -l plugin_cmds (__drift_completion_words "agy plugin " | sort -u)
set -l plugins_cmds (__drift_completion_words "agy plugins " | sort -u)
if test "$plugin_cmds" != "$plugins_cmds"
    echo "  MISSING or mismatched subcommands between agy plugin and agy plugins"
    set alias_drift 1
end

set -l agy_model_opts (__drift_completion_words "agy --model " | sort -u)
set -l antigravity_model_opts (__drift_completion_words "antigravity --model " | sort -u)
if test "$agy_model_opts" != "$antigravity_model_opts"
    echo "  MISSING or mismatched --model completions in antigravity alias wrapper"
    set alias_drift 1
end

set -l agy_conv_opts (__drift_completion_words "agy --conversation " | sort -u)
for conv_alias in "agy --resume " "agy -r " "antigravity --resume " "antigravity -r "
    set -l alias_conv_opts (__drift_completion_words "$conv_alias" | sort -u)
    if test "$agy_conv_opts" != "$alias_conv_opts"
        echo "  MISSING or mismatched conversation completions for '$conv_alias'"
        set alias_drift 1
    end
end

for sub in "conversations " "conversations clean -" "conversations clean --agent " "conversations compact -" "conversations list -" "mcp " "plugin " "remote-control " "acp -" "install -" "login -" "mcp add -" "plugin list -" "plugin validate -" "usage -"
    set -l agy_sub_opts (__drift_completion_words "agy $sub" | sort -u)
    set -l antigravity_sub_opts (__drift_completion_words "antigravity $sub" | sort -u)
    if test "$agy_sub_opts" != "$antigravity_sub_opts"
        echo "  MISSING or mismatched completions for 'antigravity $sub'"
        set alias_drift 1
    end
end

for psub in "list -" "validate -"
    set -l plugin_sub_opts (__drift_completion_words "agy plugin $psub" | sort -u)
    set -l plugins_sub_opts (__drift_completion_words "agy plugins $psub" | sort -u)
    if test "$plugin_sub_opts" != "$plugins_sub_opts"
        echo "  MISSING or mismatched completions between 'agy plugin $psub' and 'agy plugins $psub'"
        set alias_drift 1
    end
end

if test $alias_drift -eq 0
    echo "  OK"
else
    set drift (math "$drift + $alias_drift")
end

# --- Summary ------------------------------------------------------------------

echo ""
if test $drift -gt 0
    echo "DRIFT DETECTED — completions need updating"
    exit 1
else if test $warnings -gt 0
    echo "PASSED with $warnings warning(s) — completions have extras not in --help"
    exit 0
else
    echo "NO DRIFT — completions match CLI"
    exit 0
end
