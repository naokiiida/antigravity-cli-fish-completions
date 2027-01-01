#!/usr/bin/env fish
#
# Verification script for fish completion script
#
# Tests that completions/agy.fish can be sourced and provides expected
# completions. Fish can source completions and query them directly via
# `complete -C`, so no expect/interactive testing is needed.
#
# Exit codes:
#   0 - Verification passed
#   1 - Verification failed

set -l script_dir (status dirname)
set -l repo_root (builtin realpath "$script_dir/..")
set -l completion_file "$repo_root/completions/agy.fish"

if not test -f "$completion_file"
    echo "Error: Completion file not found: $completion_file"
    exit 1
end

# Isolate completion path so tests do not autoload stale installed completions
set -g fish_complete_path "$repo_root/completions"

echo "Verifying completion script: $completion_file"

set -l total_tests 14

# Test 1: Syntax check
echo "  [1/$total_tests] Running syntax check..."
if not fish -n "$completion_file" 2>&1
    echo ""
    echo "FAIL: Syntax error in $completion_file"
    exit 1
end

# Test 2: Source and check basic completions
echo "  [2/$total_tests] Checking subcommand completions..."
source "$completion_file"
set -l completions (complete -C "agy " 2>/dev/null)
if test (count $completions) -lt 5
    echo "FAIL: Too few completions registered (got "(count $completions)")"
    exit 1
end

set -l completion_tokens (string replace -r '\t.*' '' -- $completions)
set -l required_subcommands acp agent agentview changelog conversations help install login logout mcp mic-serve models plugin remote-control server update usage
for cmd in $required_subcommands
    if not contains -- $cmd $completion_tokens
        echo "FAIL: Missing subcommand: $cmd"
        exit 1
    end
end

# Regression guard: aliases should be hidden from top-level completions
set -l hidden_aliases agents plugins
for alias_cmd in $hidden_aliases
    if contains -- $alias_cmd $completion_tokens
        echo "FAIL: Alias should be hidden from top-level completions: $alias_cmd"
        exit 1
    end
end

# Test 3: Check mcp subcommand completions
echo "  [3/$total_tests] Checking mcp subcommand completions..."
set -l mcp_completions (complete -C "agy mcp " 2>/dev/null)
for subcmd in add list remove enable disable
    if not string match -q "*$subcmd*" -- $mcp_completions
        echo "FAIL: Missing mcp subcommand: $subcmd"
        exit 1
    end
end

# Test 4: Check flag completions
echo "  [4/$total_tests] Checking flag completions..."
set -l flag_completions (complete -C "agy -" 2>/dev/null)
for flag in add-dir agent continue conversation dangerously-skip-permissions disable-slash-commands \
    effort hub hub-port input-format json-schema log-file mode model new-project no-server output-format print print-timeout \
    project prompt prompt-interactive remote-agent remote-control resume sandbox server settings
    if not string match -q "*$flag*" -- $flag_completions
        echo "FAIL: Missing flag: --$flag"
        exit 1
    end
end
for short_flag in c i p r
    if not string match -rq "^-$short_flag\b" -- $flag_completions
        echo "FAIL: Missing short flag: -$short_flag"
        exit 1
    end
end

# Test 5: Check plugin subcommand completions
echo "  [5/$total_tests] Checking plugin subcommand completions..."
set -l plugin_completions (complete -C "agy plugin " 2>/dev/null)
for subcmd in list import install uninstall enable disable validate link
    if not string match -q "*$subcmd*" -- $plugin_completions
        echo "FAIL: Missing plugin subcommand: $subcmd"
        exit 1
    end
end

set -l validate_completions (complete -C "agy plugin validate -" 2>/dev/null)
for flag in strict json help
    if not string match -q "*$flag*" -- $validate_completions
        echo "FAIL: Missing plugin validate flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $validate_completions
    echo "FAIL: Missing plugin validate short flag: -h"
    exit 1
end

set -l list_completions (complete -C "agy plugin list -" 2>/dev/null)
if not string match -q "*json*" -- $list_completions
    echo "FAIL: Missing plugin list flag: --json"
    exit 1
end

set -l plugins_validate_completions (complete -C "agy plugins validate -" 2>/dev/null)
for flag in strict json help
    if not string match -q "*$flag*" -- $plugins_validate_completions
        echo "FAIL: Missing plugins validate flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $plugins_validate_completions
    echo "FAIL: Missing plugins validate short flag: -h"
    exit 1
end

set -l plugins_list_completions (complete -C "agy plugins list -" 2>/dev/null)
if not string match -q "*json*" -- $plugins_list_completions
    echo "FAIL: Missing plugins list flag: --json"
    exit 1
end

for cmd_prefix in "agy plugin" "agy plugins"
    set -l plugin_top_flags (complete -C "$cmd_prefix -" 2>/dev/null | string replace -r '\t.*' '')
    for flag in -h --help
        if not contains -- $flag $plugin_top_flags
            echo "FAIL: Missing $cmd_prefix flag: $flag"
            exit 1
        end
    end

    set -l list_flag_tokens (complete -C "$cmd_prefix list -" 2>/dev/null | string replace -r '\t.*' '')
    for leaked in -h --help
        if contains -- $leaked $list_flag_tokens
            echo "FAIL: Leaked flag into $cmd_prefix list: $leaked"
            exit 1
        end
    end

    set -l install_flag_tokens (complete -C "$cmd_prefix install -" 2>/dev/null | string replace -r '\t.*' '')
    for leaked in --dir --skip-aliases --skip-path -h --help
        if contains -- $leaked $install_flag_tokens
            echo "FAIL: Leaked flag into $cmd_prefix install: $leaked"
            exit 1
        end
    end

    for subcmd in import uninstall enable disable link
        set -l sub_flag_tokens (complete -C "$cmd_prefix $subcmd -" 2>/dev/null | string replace -r '\t.*' '')
        for leaked in -h --help
            if contains -- $leaked $sub_flag_tokens
                echo "FAIL: Leaked flag into $cmd_prefix $subcmd: $leaked"
                exit 1
            end
        end
    end

    set -l plugin_help_tokens (complete -C "$cmd_prefix help " 2>/dev/null | string replace -r '\t.*' '')
    for leaked in acp install mcp
        if contains -- $leaked $plugin_help_tokens
            echo "FAIL: Leaked top-level subcommand into $cmd_prefix help: $leaked"
            exit 1
        end
    end

    set -l import_flag_tokens (complete -C "$cmd_prefix import -" 2>/dev/null | string replace -r '\t.*' '')
    if not contains -- --force $import_flag_tokens
        echo "FAIL: Missing $cmd_prefix import flag: --force"
        exit 1
    end

    set -l import_completions (complete -C "$cmd_prefix import " 2>/dev/null)
    for source in gemini claude
        if not string match -q "*$source*" -- $import_completions
            echo "FAIL: Missing $cmd_prefix import source: $source"
            exit 1
        end
    end
end

# Test 6: Helper function existence
echo "  [6/$total_tests] Checking helper functions..."
for fn in __fish_agy_conversations __fish_agy_agents __fish_agy_mcp_servers \
    __fish_agy_mcp_enabled_servers __fish_agy_mcp_disabled_servers \
    __fish_agy_installed_plugins __fish_agy_enabled_plugins __fish_agy_disabled_plugins \
    __fish_agy_cache_dir __fish_agy_marketplace_dirs __fish_agy_marketplaces \
    __fish_agy_marketplace_plugins __fish_agy_mcp_add_command \
    __fish_agy_plugin_install_target __fish_agy_plugin_link_token_count \
    __fish_agy_plugin_link_arg1 __fish_agy_plugin_link_arg2
    if not functions -q $fn
        echo "FAIL: Missing helper function: $fn"
        exit 1
    end
end

# Test 7: Check remote-control subcommand completions
echo "  [7/$total_tests] Checking remote-control subcommand completions..."
set -l rc_completions (complete -C "agy remote-control " 2>/dev/null)
for subcmd in start status stop pair unpair
    if not string match -q "*$subcmd*" -- $rc_completions
        echo "FAIL: Missing remote-control subcommand: $subcmd"
        exit 1
    end
end

set -l server_completions (complete -C "agy server " 2>/dev/null)
for subcmd in start status stop restart run
    if not string match -q "*$subcmd*" -- $server_completions
        echo "FAIL: Missing server subcommand: $subcmd"
        exit 1
    end
end

set -l conv_completions (complete -C "agy conversations " 2>/dev/null)
for subcmd in list clean compact
    if not string match -q "*$subcmd*" -- $conv_completions
        echo "FAIL: Missing conversations subcommand: $subcmd"
        exit 1
    end
end

# Test 8: Check subcommand flag completions
echo "  [8/$total_tests] Checking subcommand flag completions..."
set -l acp_flags (complete -C "agy acp -" 2>/dev/null)
for flag in add-dir agent app-data-dir app_data_dir cli_dir_name cli_log_file cloud_code_endpoint \
    dangerously-skip-permissions disable-telemetry disable_telemetry gemini-dir gemini_dir help \
    ide-mcp-port ide_mcp_port include-default-customizations is_google3_workspace is_google_internal \
    log-file login override_user_agent_name process-per-session sandbox stdio use_stubby_auth worker
    if not string match -q "*$flag*" -- $acp_flags
        echo "FAIL: Missing acp flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $acp_flags
    echo "FAIL: Missing acp short flag: -h"
    exit 1
end

set -l install_completions (complete -C "agy install -" 2>/dev/null)
for flag in dir skip-aliases skip-path help
    if not string match -q "*$flag*" -- $install_completions
        echo "FAIL: Missing install flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $install_completions
    echo "FAIL: Missing install short flag: -h"
    exit 1
end

set -l mcp_add_flags (complete -C "agy mcp add -" 2>/dev/null)
for flag in env header type help
    if not string match -q "*$flag*" -- $mcp_add_flags
        echo "FAIL: Missing mcp add flag: --$flag"
        exit 1
    end
end
for short_flag in H e t h
    if not string match -rq "^-$short_flag\b" -- $mcp_add_flags
        echo "FAIL: Missing mcp add short flag: -$short_flag"
        exit 1
    end
end

set -l mic_serve_flags (complete -C "agy mic-serve -" 2>/dev/null)
for flag in addr help
    if not string match -q "*$flag*" -- $mic_serve_flags
        echo "FAIL: Missing mic-serve flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $mic_serve_flags
    echo "FAIL: Missing mic-serve short flag: -h"
    exit 1
end

set -l rc_start_flags (complete -C "agy remote-control start -" 2>/dev/null)
for flag in name session help
    if not string match -q "*$flag*" -- $rc_start_flags
        echo "FAIL: Missing remote-control start flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $rc_start_flags
    echo "FAIL: Missing remote-control start short flag: -h"
    exit 1
end

set -l conv_list_flags (complete -C "agy conversations list -" 2>/dev/null)
for flag in limit sort help
    if not string match -q "*$flag*" -- $conv_list_flags
        echo "FAIL: Missing conversations list flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $conv_list_flags
    echo "FAIL: Missing conversations list short flag: -h"
    exit 1
end

set -l conv_clean_flags (complete -C "agy conversations clean -" 2>/dev/null)
for flag in agent dry-run hidden keep-recent min-size older-than yes help
    if not string match -q "*$flag*" -- $conv_clean_flags
        echo "FAIL: Missing conversations clean flag: --$flag"
        exit 1
    end
end
for short_flag in y h
    if not string match -rq "^-$short_flag\b" -- $conv_clean_flags
        echo "FAIL: Missing conversations clean short flag: -$short_flag"
        exit 1
    end
end

for other_conv_sub in list compact
    set -l other_conv_flags (complete -C "agy conversations $other_conv_sub -" 2>/dev/null | string replace -r '\t.*' '')
    for leaked in --agent --hidden
        if contains -- $leaked $other_conv_flags
            echo "FAIL: Leaked conversations clean flag into agy conversations $other_conv_sub: $leaked"
            exit 1
        end
    end
end

set -l conv_compact_flags (complete -C "agy conversations compact -" 2>/dev/null)
for flag in delete-backups dry-run undo yes help
    if not string match -q "*$flag*" -- $conv_compact_flags
        echo "FAIL: Missing conversations compact flag: --$flag"
        exit 1
    end
end
for short_flag in y h
    if not string match -rq "^-$short_flag\b" -- $conv_compact_flags
        echo "FAIL: Missing conversations compact short flag: -$short_flag"
        exit 1
    end
end

set -l usage_flags (complete -C "agy usage -" 2>/dev/null)
for flag in json output-format help
    if not string match -q "*$flag*" -- $usage_flags
        echo "FAIL: Missing usage flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $usage_flags
    echo "FAIL: Missing usage short flag: -h"
    exit 1
end

set -l login_flags (complete -C "agy login -" 2>/dev/null)
for flag in no-browser status help
    if not string match -q "*$flag*" -- $login_flags
        echo "FAIL: Missing login flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $login_flags
    echo "FAIL: Missing login short flag: -h"
    exit 1
end

for simple_subcmd in agent agents changelog logout models update
    set -l simple_flags (complete -C "agy $simple_subcmd -" 2>/dev/null)
    if not string match -q "*help*" -- $simple_flags
        echo "FAIL: Missing $simple_subcmd flag: --help"
        exit 1
    end
    if not string match -rq '^-h\b' -- $simple_flags
        echo "FAIL: Missing $simple_subcmd short flag: -h"
        exit 1
    end
end

for mcp_subcmd in remove list enable disable
    set -l mcp_sub_flags (complete -C "agy mcp $mcp_subcmd -" 2>/dev/null)
    if not string match -q "*help*" -- $mcp_sub_flags
        echo "FAIL: Missing mcp $mcp_subcmd flag: --help"
        exit 1
    end
    if not string match -rq '^-h\b' -- $mcp_sub_flags
        echo "FAIL: Missing mcp $mcp_subcmd short flag: -h"
        exit 1
    end
end

for rc_subcmd in status stop unpair
    set -l rc_sub_flags (complete -C "agy remote-control $rc_subcmd -" 2>/dev/null)
    if not string match -q "*help*" -- $rc_sub_flags
        echo "FAIL: Missing remote-control $rc_subcmd flag: --help"
        exit 1
    end
    if not string match -rq '^-h\b' -- $rc_sub_flags
        echo "FAIL: Missing remote-control $rc_subcmd short flag: -h"
        exit 1
    end
end

set -l rc_pair_flags (complete -C "agy remote-control pair -" 2>/dev/null)
for flag in no-qr help
    if not string match -q "*$flag*" -- $rc_pair_flags
        echo "FAIL: Missing remote-control pair flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $rc_pair_flags
    echo "FAIL: Missing remote-control pair short flag: -h"
    exit 1
end

set -l agentview_flags (complete -C "agy agentview -" 2>/dev/null)
for flag in needs-you remote-agent help
    if not string match -q "*$flag*" -- $agentview_flags
        echo "FAIL: Missing agentview flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $agentview_flags
    echo "FAIL: Missing agentview short flag: -h"
    exit 1
end

set -l server_restart_flags (complete -C "agy server restart -" 2>/dev/null)
for flag in force wait help
    if not string match -q "*$flag*" -- $server_restart_flags
        echo "FAIL: Missing server restart flag: --$flag"
        exit 1
    end
end
if not string match -rq '^-h\b' -- $server_restart_flags
    echo "FAIL: Missing server restart short flag: -h"
    exit 1
end

for srv_subcmd in start status stop run
    set -l srv_sub_flags (complete -C "agy server $srv_subcmd -" 2>/dev/null)
    if not string match -q "*help*" -- $srv_sub_flags
        echo "FAIL: Missing server $srv_subcmd flag: --help"
        exit 1
    end
    if not string match -rq '^-h\b' -- $srv_sub_flags
        echo "FAIL: Missing server $srv_subcmd short flag: -h"
        exit 1
    end
end

# Test 9: Flag value completions (enumerated flags)
echo "  [9/$total_tests] Checking flag value completions..."
set -l effort_completions (complete -C "agy --effort " 2>/dev/null)
for val in none low medium high xhigh max
    if not string match -q "*$val*" -- $effort_completions
        echo "FAIL: Missing effort value: $val"
        exit 1
    end
end

set -l mode_completions (complete -C "agy --mode " 2>/dev/null)
for val in accept-edits auto plan
    if not string match -q "*$val*" -- $mode_completions
        echo "FAIL: Missing mode value: $val"
        exit 1
    end
end

set -l timeout_completions (complete -C "agy --print-timeout " 2>/dev/null)
for val in 30s 1m 5m 10m 1h
    if not string match -q "*$val*" -- $timeout_completions
        echo "FAIL: Missing print-timeout preset value: $val"
        exit 1
    end
end

set -l conv_sort_completions (complete -C "agy conversations list --sort " 2>/dev/null)
for val in size age
    if not string match -q "*$val*" -- $conv_sort_completions
        echo "FAIL: Missing conversations list --sort value: $val"
        exit 1
    end
end

set -l input_fmt_completions (complete -C "agy --input-format " 2>/dev/null)
for val in text stream-json
    if not string match -q "*$val*" -- $input_fmt_completions
        echo "FAIL: Missing input-format value: $val"
        exit 1
    end
end

set -l output_fmt_completions (complete -C "agy --output-format " 2>/dev/null)
for val in text json stream-json
    if not string match -q "*$val*" -- $output_fmt_completions
        echo "FAIL: Missing output-format value: $val"
        exit 1
    end
end

set -l usage_output_fmt_completions (complete -C "agy usage --output-format " 2>/dev/null)
for val in text json stream-json
    if not string match -q "*$val*" -- $usage_output_fmt_completions
        echo "FAIL: Missing usage --output-format value: $val"
        exit 1
    end
end

set -l mcp_type_completions (complete -C "agy mcp add --type " 2>/dev/null)
for val in stdio http
    if not string match -q "*$val*" -- $mcp_type_completions
        echo "FAIL: Missing mcp add --type value: $val"
        exit 1
    end
end

# Test 10: No legacy external commands (regression guard)
echo "  [10/$total_tests] Checking for legacy external commands..."
set -l src (cat "$completion_file")
for legacy in "stat -f" "stat -c" "date +%s" "(basename "
    if string match -q "*$legacy*" -- $src
        echo "FAIL: Legacy external command found: $legacy"
        exit 1
    end
end

# Test 11: Top-level flags do not leak into subcommands (regression guard)
echo "  [11/$total_tests] Checking subcommand flag isolation..."
for sub in "agentview --" "conversations list --" "conversations clean --" "conversations compact --" "remote-control pair --" "remote-control start --" "server start --" "server restart --" "install --" "login --" "logout --" "mcp add --" "mic-serve --" "plugin list --" "plugin validate --" "usage --"
    set -l sub_flags (complete -C "agy $sub" 2>/dev/null | string replace -r '\t.*' '')
    for leaked in continue conversation effort hub hub-port mode model no-server print remote-agent resume sandbox server settings
        if test "$sub" = "agentview --" -a "$leaked" = remote-agent
            continue
        end
        if contains -- "--$leaked" $sub_flags
            echo "FAIL: Leaked top-level flag into 'agy $sub': --$leaked"
            exit 1
        end
    end
end

# Test 12: Check positional completions (mcp add, plugin install, plugin link, help)
echo "  [12/$total_tests] Checking positional completions..."
set -l mcp_add_cmd (complete -C "agy mcp add test-server " 2>/dev/null)
if test (count $mcp_add_cmd) -lt 5
    echo "FAIL: mcp add failed to provide command completions (got "(count $mcp_add_cmd)")"
    exit 1
end

set -l plugin_install_comp (complete -C "agy plugin install " 2>/dev/null)
if test (count $plugin_install_comp) -lt 1
    echo "FAIL: plugin install failed to provide completions"
    exit 1
end

# Check plugin link marketplace completion if marketplaces are available, or test helper directly with mock
set -l plugin_link_comp (complete -C "agy plugin link " 2>/dev/null)
if test (count $plugin_link_comp) -gt 0
    if not string match -q "*antigravity-plugins-official*" -- $plugin_link_comp
        echo "FAIL: plugin link failed to complete marketplace name"
        exit 1
    end
else
    # In isolated CI environments without pre-cached marketplaces, verify with a temporary mock cache
    set -l mock_cache (mktemp -d)
    mkdir -p "$mock_cache/cache/marketplaces/antigravity-plugins-official"
    set -lx ANTIGRAVITY_APP_DATA_DIR "$mock_cache"
    set -l mock_comp (complete -C "agy plugin link " 2>/dev/null)
    rm -rf "$mock_cache"
    if not string match -q "*antigravity-plugins-official*" -- $mock_comp
        echo "FAIL: plugin link failed to complete marketplace name (mock test failed)"
        exit 1
    end
end

set -l help_subcmd_comp (complete -C "agy help " 2>/dev/null)
for subcmd in acp agent agentview changelog conversations install mcp mic-serve models plugin remote-control server update usage
    if not string match -q "*$subcmd*" -- $help_subcmd_comp
        echo "FAIL: agy help failed to complete subcommand: $subcmd"
        exit 1
    end
end

begin
    set -l mock_home (mktemp -d)
    mkdir -p "$mock_home/.gemini/antigravity-cli/conversations"
    mkdir -p "$mock_home/.gemini/config/agents"
    set -l mock_uuid 12345678-1234-1234-1234-123456789abc
    touch "$mock_home/.gemini/antigravity-cli/conversations/$mock_uuid.db"
    printf -- "---\ndescription: Mock agent\n---\n" >"$mock_home/.gemini/config/agents/mock-clean-agent.md"
    set -lx HOME "$mock_home"
    for conv_flag in --conversation --resume -r
        set -l conv_comp (complete -C "agy $conv_flag " 2>/dev/null | string replace -r '\t.*' '')
        if not contains -- $mock_uuid $conv_comp
            rm -rf "$mock_home"
            echo "FAIL: agy $conv_flag failed to complete conversation UUID"
            exit 1
        end
    end
    for conv_subcmd in clean compact
        set -l conv_comp (complete -C "agy conversations $conv_subcmd " 2>/dev/null | string replace -r '\t.*' '')
        if not contains -- $mock_uuid $conv_comp
            rm -rf "$mock_home"
            echo "FAIL: agy conversations $conv_subcmd failed to complete conversation UUID"
            exit 1
        end
    end
    set -l clean_agent_comp (complete -C "agy conversations clean --agent " 2>/dev/null | string replace -r '\t.*' '')
    if not contains -- mock-clean-agent $clean_agent_comp
        rm -rf "$mock_home"
        echo "FAIL: agy conversations clean --agent failed to complete mock-clean-agent"
        exit 1
    end
    if contains -- $mock_uuid $clean_agent_comp
        rm -rf "$mock_home"
        echo "FAIL: agy conversations clean --agent leaked conversation UUID"
        exit 1
    end
    rm -rf "$mock_home"
end

# Test 13: Model completion verification
echo "  [13/$total_tests] Checking model options in __fish_agy_known_models..."
set -l known_models (__fish_agy_known_models | string replace -r '\t.*' '')
set -l model_flag_comp (complete -C "agy --model " 2>/dev/null | string replace -r '\t.*' '')
set -l alias_model_flag_comp (complete -C "antigravity --model " 2>/dev/null | string replace -r '\t.*' '')
for model in gemini-4-neon-xhigh gemini-4-neon-high gemini-4-neon-medium gemini-4-neon-low \
    gemini-4-carbon-high gemini-4-carbon-medium gemini-4-carbon-low \
    gemini-helium-xhigh gemini-helium-high gemini-helium-medium gemini-helium-low \
    gemini-4-hydrogen-xhigh gemini-4-hydrogen-high gemini-4-hydrogen-medium gemini-4-hydrogen-low \
    gemini-pro-orchestrator-neon gemini-pro-orchestrator \
    claude-opus-5-5-high claude-opus-5-5-medium claude-opus-5-5-low \
    claude-sonnet-5-5-high claude-sonnet-5-5-medium claude-sonnet-5-5-low
    if not contains -- $model $known_models
        echo "FAIL: Missing known model option: $model"
        exit 1
    end
    if not contains -- $model $model_flag_comp
        echo "FAIL: Missing --model flag completion option: $model"
        exit 1
    end
end
for retired_model in gemini-pro-orchestrator-g1-pro \
    gemini-pro-orchestrator-argon \
    gemini-4-argon-high gemini-4-argon-medium gemini-4-argon-low \
    gemini-3.8-flash-high gemini-3.8-flash-medium gemini-3.8-flash-low \
    gpt-oss-120b-medium
    if contains -- $retired_model $known_models; or contains -- $retired_model $model_flag_comp
        echo "FAIL: Retired model still present in completions: $retired_model"
        exit 1
    end
end
set -l sorted_model_comp (printf '%s\n' $model_flag_comp | sort -u)
set -l sorted_alias_model_comp (printf '%s\n' $alias_model_flag_comp | sort -u)
if test (count $sorted_alias_model_comp) -lt 10; or test "$sorted_model_comp" != "$sorted_alias_model_comp"
    echo "FAIL: Alias completion (antigravity --model) does not match agy --model completions"
    exit 1
end

# Test 14: Alias completion propagation (antigravity wraps agy)
echo "  [14/$total_tests] Checking alias completion wrapper (antigravity -> agy and plugins -> plugin)..."
set -l agy_subcmds (complete -C "agy " 2>/dev/null | string replace -r '\t.*' '' | sort -u)
set -l alias_subcmds (complete -C "antigravity " 2>/dev/null | string replace -r '\t.*' '' | sort -u)
if test (count $alias_subcmds) -lt 5; or test "$agy_subcmds" != "$alias_subcmds"
    echo "FAIL: Alias completion (antigravity) does not match agy completions"
    exit 1
end

set -l agy_flags (complete -C "agy -" 2>/dev/null | string replace -r '\t.*' '' | sort -u)
set -l alias_flags (complete -C "antigravity -" 2>/dev/null | string replace -r '\t.*' '' | sort -u)
if test (count $alias_flags) -lt 10; or test "$agy_flags" != "$alias_flags"
    echo "FAIL: Alias flag completion (antigravity) does not match agy flag completions"
    exit 1
end

set -l plugin_subcmds (complete -C "agy plugin " 2>/dev/null | string replace -r '\t.*' '' | sort -u)
set -l plugins_alias_subcmds (complete -C "agy plugins " 2>/dev/null | string replace -r '\t.*' '' | sort -u)
if test (count $plugins_alias_subcmds) -lt 5; or test "$plugin_subcmds" != "$plugins_alias_subcmds"
    echo "FAIL: Alias completion (agy plugins) does not match agy plugin completions"
    exit 1
end

for sub in "agentview -" "conversations " "conversations clean -" "conversations compact -" "conversations list -" "mcp " "plugin " "remote-control " "remote-control pair -" "server " "server restart -" "acp -" "install -" "mcp add -" "plugin validate -" "usage -"
    set -l agy_sub (complete -C "agy $sub" 2>/dev/null | string replace -r '\t.*' '' | sort -u)
    set -l alias_sub (complete -C "antigravity $sub" 2>/dev/null | string replace -r '\t.*' '' | sort -u)
    if test (count $alias_sub) -lt 3; or test "$agy_sub" != "$alias_sub"
        echo "FAIL: Alias completion (antigravity $sub) does not match agy $sub completions"
        exit 1
    end
end

set -l agy_plugin_list (complete -C "agy plugin list -" 2>/dev/null | string replace -r '\t.*' '' | sort -u)
set -l alias_plugin_list (complete -C "antigravity plugin list -" 2>/dev/null | string replace -r '\t.*' '' | sort -u)
if test (count $alias_plugin_list) -ne 1; or test "$agy_plugin_list" != "$alias_plugin_list"
    echo "FAIL: Alias completion (antigravity plugin list -) does not match agy plugin list - completions"
    exit 1
end

echo ""
echo "VERIFICATION PASSED"
echo "==================="
echo "All checks passed. "(count $completions)" top-level completions registered."
exit 0
