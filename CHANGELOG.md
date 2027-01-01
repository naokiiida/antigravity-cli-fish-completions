# Changelog

All notable changes to antigravity-cli-fish-completions are documented here.

## [Unreleased]

## [1.6.7] - 2027-01-01

### Added
- Added `--agent` (with dynamic `__fish_agy_agents` completion) and `--hidden` flags to `agy conversations clean` in `completions/agy.fish`.
- Expanded test coverage in `scripts/verify-completions.fish` and `scripts/drift-check.fish` for `conversations clean --agent` and `--hidden` flags, isolation, mock agent completion, and `antigravity` alias parity.

### Changed
- Updated `agy conversations clean` `--keep-recent` and `--older-than` descriptions in `completions/agy.fish` to match `agy` v1.6.7 `--help` output.
- Bumped tracked CLI version in `agy-version` from 1.6.6 to 1.6.7.

## [1.6.6] - 2026-12-31

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.6.6 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.6.5 to 1.6.6.

## [1.6.5] - 2026-12-30

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.6.5 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.6.4 to 1.6.5.

## [1.6.4] - 2026-12-25

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.6.4 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.6.3 to 1.6.4.

## [1.6.3] - 2026-12-24

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.6.3 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.6.2 to 1.6.3.

## [1.6.2] - 2026-12-23

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.6.2 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.6.1 to 1.6.2.

## [1.6.1] - 2026-12-19

### Added
- Added `remote-control unpair` subcommand and its `-h`/`--help` flags in `completions/agy.fish`.
- Added `gemini-helium-xhigh`, `gemini-helium-high`, `gemini-helium-medium`, and `gemini-helium-low` (`Gemini Helium`) model options to `__fish_agy_known_models` in `completions/agy.fish`.
- Updated test coverage in `scripts/verify-completions.fish` and `scripts/drift-check.fish` for `remote-control unpair`, `gemini-helium-*`, and retired `gemini-pro-orchestrator-argon`.

### Changed
- Updated `gemini-4-neon-*`, `gemini-4-carbon-*`, and `gemini-4-hydrogen-*` model descriptions in `__fish_agy_known_models` from `Gemini 4 ...` to `Gemini ...` to match `agy models` output.
- Bumped tracked CLI version in `agy-version` from 1.6.0 to 1.6.1.

### Removed
- Removed retired `gemini-pro-orchestrator-argon` model option from `__fish_agy_known_models`.

## [1.6.0] - 2026-12-18

### Added
- Added `agentview` subcommand and its `--needs-you`, `--remote-agent`, and `-h`/`--help` flags.
- Added `server` subcommand (`start`, `status`, `stop`, `restart`, `run`) and `server restart` flags (`--force`, `--wait`).
- Added `remote-control pair` subcommand and its `--no-qr` and `-h`/`--help` flags.
- Added `--server` and `--no-server` top-level flags.
- Added `none` option to `--effort` top-level flag values.
- Added `agentview` and `server` to `agy help` subcommand completions.
- Added drift and verification test coverage for `agentview`, `server`, `remote-control pair`, `--server`, `--no-server`, and `--effort none` in `scripts/drift-check.fish` and `scripts/verify-completions.fish`.

### Changed
- Updated `remote-control` top-level description to match `agy --help`.
- Bumped tracked CLI version in `agy-version` from 1.5.32 to 1.6.0.

## [1.5.32] - 2026-12-17

### Added
- Added `--hub` and `--hub-port` top-level flags in `completions/agy.fish`.
- Added test coverage for `--hub` and `--hub-port` flags and flag isolation in `scripts/verify-completions.fish`.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.31 to 1.5.32.

## [1.5.31] - 2026-12-16

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.31 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.30 to 1.5.31.

## [1.5.30] - 2026-12-13

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.30 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.29 to 1.5.30.

## [1.5.29] - 2026-12-12

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.29 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.28 to 1.5.29.

## [1.5.28] - 2026-12-11

### Added
- Added `login` subcommand completion (`--no-browser`, `--status`, `-h`, `--help`) and `logout` subcommand completion (`-h`, `--help`) in `completions/agy.fish` and `help` subcommand list.
- Added test coverage for `login` and `logout` subcommands, flags, and flag isolation in `scripts/verify-completions.fish` and `scripts/drift-check.fish`.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.27 to 1.5.28.

## [1.5.27] - 2026-12-10

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.27 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.26 to 1.5.27.

## [1.5.26] - 2026-12-09

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.26 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.25 to 1.5.26.

## [1.5.25] - 2026-12-06

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.25 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.24 to 1.5.25.

## [1.5.24] - 2026-12-05

### Added
- Added `--force` flag completion to `plugin import` / `plugins import` in `completions/agy.fish`.
- Expanded `scripts/verify-completions.fish` and `scripts/drift-check.fish` to validate `plugin import --force` flag registration/isolation and guard against retired model IDs.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.22 to 1.5.24.

### Removed
- Removed 7 retired model suggestions from `__fish_agy_known_models` in `completions/agy.fish` (`gemini-4-argon-{high,medium,low}`, `gemini-3.8-flash-{high,medium,low}`, `gpt-oss-120b-medium`) to match `agy models` in v1.5.24.

## [1.5.22] - 2026-12-03

### Added
- Added `usage` top-level subcommand completions in `completions/agy.fish` with `--json`, `--output-format` (`text`, `json`, `stream-json`), and `-h`/`--help` flags, and registered `usage` in `help` subcommand completions.
- Expanded `scripts/verify-completions.fish` and `scripts/drift-check.fish` to cover `usage` subcommand registration, flags, `--output-format` values, flag isolation, `help` completion, and `antigravity` alias parity.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.21 to 1.5.22.

## [1.5.21] - 2026-12-02

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.21 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.20 to 1.5.21.

## [1.5.20] - 2026-11-30

### Added
- Added `conversations` top-level subcommand completions in `completions/agy.fish` (`list`, `clean`, `compact`) and registered `conversations` in `help` subcommand completions.
- Added `conversations list` flags (`--limit`, `--sort` with `size`/`age`, `-h`/`--help`), `conversations clean` flags (`--dry-run`, `--keep-recent`, `--min-size`, `--older-than`, `-y`/`--yes`, `-h`/`--help`) with dynamic conversation ID positional completions (`__fish_agy_conversations`), and `conversations compact` flags (`--delete-backups`, `--dry-run`, `--undo`, `-y`/`--yes`, `-h`/`--help`) with dynamic conversation ID positional completions.
- Expanded `scripts/verify-completions.fish` and `scripts/drift-check.fish` to cover `conversations` subcommands, flags, `--sort` values, flag isolation, positional conversation ID completions, and `antigravity` alias parity.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.18 to 1.5.20.

## [1.5.18] - 2026-11-27

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.18 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.17 to 1.5.18.

## [1.5.17] - 2026-11-26

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.17 (no new CLI flags, subcommands, or model options).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.16 to 1.5.17.

## [1.5.16] - 2026-11-25

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.16.
- Added `-r` and `--resume` top-level flag completions (aliases for `--conversation`) with dynamic conversation ID suggestions in `completions/agy.fish`.
- Expanded static verification in `scripts/verify-completions.fish` to validate `-r`/`--resume` flag registration, subcommand flag isolation, and conversation UUID completion parity with `--conversation`.
- Expanded dynamic alias parity checks in `scripts/drift-check.fish` (Test 7) to verify `agy --resume`, `agy -r`, `antigravity --resume`, and `antigravity -r` match `agy --conversation` completions.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.15 to 1.5.16.

## [1.5.15] - 2026-11-24

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.15.
- Added `gemini-4-carbon-high`, `gemini-4-carbon-medium`, `gemini-4-carbon-low`, `gemini-pro-orchestrator` (`Orchestrator (Carbon)`), and `gemini-pro-orchestrator-argon` (`Orchestrator (Argon)`) to `--model` completion suggestions in `completions/agy.fish`.
- Expanded static verification in `scripts/verify-completions.fish` (Test 13) to assert all 27 current models and guard against the retired `gemini-pro-orchestrator-g1-pro` model ID.
- Expanded dynamic model drift detection in `scripts/drift-check.fish` (Test 6) to validate `--model` display descriptions against `agy models`.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.14 to 1.5.15.

### Removed
- Removed retired `gemini-pro-orchestrator-g1-pro` model suggestion from `completions/agy.fish` (replaced by `gemini-pro-orchestrator-argon`).

## [1.5.14] - 2026-11-22

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.14.
- Expanded static verification in `scripts/verify-completions.fish` for `plugin`/`plugins` subcommand flag isolation (`list`, `install`, `import`, `uninstall`, `enable`, `disable`, `link`, `help`), multi-subcommand root flag isolation (Test 11), and nested `antigravity` alias parity (`install`, `mcp add`, `plugin list`, `plugin validate`).
- Expanded dynamic drift detection in `scripts/drift-check.fish` with plugin subcommand flag isolation checks (`plugin list`, `plugin install`) and broader `antigravity` nested alias parity checks (Test 7).

### Changed
- Aligned `agy remote-control start --session` description in `completions/agy.fish` with `agy` v1.5.14 `--help` output.
- Bumped tracked CLI version in `agy-version` from 1.5.13 to 1.5.14.

### Fixed
- Scoped top-level `install` flags and `help` subcommand completions in `completions/agy.fish` with `not __fish_seen_subcommand_from plugin plugins` so `agy plugin install` no longer leaks `agy install` flags (`--dir`, `--skip-aliases`, `--skip-path`) and `agy plugin help` no longer suggests top-level subcommands.
- Scoped `plugin`/`plugins` `-h`/`--help` flags to top-level `plugin` and `plugin validate` so unsupported subcommands (`list`, `import`, `install`, `uninstall`, `enable`, `disable`, `link`) no longer suggest `-h`/`--help`.

## [1.5.13] - 2026-11-20

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.12 and v1.5.13 (including Gemini 4 Neon model completions across `GEMINI_API_KEY`, `AGY_ADC_AUTH`, and enterprise model gateways).
- Expanded static verification in `scripts/verify-completions.fish` (Test 14) to verify subcommand and flag propagation (`mcp`, `plugin`, `remote-control`, `acp`) through the `antigravity` alias wrapper.
- Expanded dynamic alias parity checks in `scripts/drift-check.fish` (Test 7) for nested `antigravity` subcommands and `plugin` vs `plugins` subcommand flags (`list`, `validate`).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.11 to 1.5.13.

## [1.5.11] - 2026-11-19

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.11.
- Added `gemini-4-neon-xhigh`, `gemini-4-neon-high`, `gemini-4-neon-medium`, `gemini-4-neon-low`, and `gemini-pro-orchestrator-neon` (`Orchestrator (Neon)`) to `--model` completion suggestions in `completions/agy.fish`.
- Expanded static verification in `scripts/verify-completions.fish` (Test 13) to assert all 23 models across `__fish_agy_known_models`, `agy --model`, and `antigravity --model`.
- Expanded alias parity drift detection in `scripts/drift-check.fish` (Test 7) to verify `antigravity --model` matches `agy --model`.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.10 to 1.5.11.

## [1.5.10] - 2026-11-18

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.2 through v1.5.10.
- Added `gemini-4-hydrogen-xhigh`, `gemini-4-hydrogen-high`, `gemini-4-hydrogen-medium`, `gemini-4-hydrogen-low`, and `gemini-pro-orchestrator-g1-pro` (`Orchestrator (Argon)`) to `--model` completion suggestions in `completions/agy.fish`.
- Expanded static verification in `scripts/verify-completions.fish` (Test 13) to assert all 18 models in both `__fish_agy_known_models` and `complete -C "agy --model "`.
- Expanded dynamic model drift detection in `scripts/drift-check.fish` (Test 6) to validate `agy --model` completions bidirectionally against `agy models`.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.1 to 1.5.10.

## [1.5.1] - 2026-11-06

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.1.
- Ensured external CLI guards (`command -q agy`) across helper functions in `completions/agy.fish` to prevent subshell errors when `agy` is not installed or during minimal CI runs.
- Enhanced positional test isolation in `scripts/verify-completions.fish` with dynamic mock cache generation for headless environments lacking pre-cached marketplace catalogs.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.5.0 to 1.5.1.

## [1.5.0] - 2026-11-05

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.5.0.
- Added `acp` subcommand completions and flags in `completions/agy.fish` for Agent Client Protocol server mode.
- Added `--remote-agent` top-level flag completion in `completions/agy.fish` for remote agent session execution.
- Added `acp` to `agy help` subcommand suggestions.
- Expanded static verification in `scripts/verify-completions.fish` to validate `acp` subcommand, `acp` flags, `--remote-agent` top-level flag, and subcommand flag isolation.
- Expanded dynamic drift check in `scripts/drift-check.fish` with flag parser support for underscores and `acp` flag validation.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.4.12 to 1.5.0.

## [1.4.12] - 2026-10-31

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.4.11 and v1.4.12.
- Expanded static verification in `scripts/verify-completions.fish` to validate `plugin` / `plugins` import sources (`gemini`, `claude`), `plugins validate` flags, `plugins list` flags, and `antigravity -> agy` flag completion propagation.
- Expanded dynamic drift check coverage in `scripts/drift-check.fish` with a dedicated alias wrapper and parity test (Test 7) verifying zero drift between canonical and alias commands (`agy` vs `antigravity`, `plugin` vs `plugins`).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.4.10 to 1.4.12.

## [1.4.10] - 2026-10-30

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.4.10.
- Added `--settings` flag completion in `completions/agy.fish` for session-scoped configuration (JSON object or file path).
- Expanded static verification in `scripts/verify-completions.fish` to validate `--settings` presence and verify subcommand flag isolation.
- Expanded dynamic drift check coverage in `scripts/drift-check.fish` for `plugins` alias subcommand tree, `agents` flags, and `plugins validate` flags.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.4.9 to 1.4.10.

## [1.4.9] - 2026-10-29

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.4.9.
- Expanded flag drift checks in `scripts/drift-check.fish` to include `update` subcommand flags.
- Expanded static verification in `scripts/verify-completions.fish` for `agents` alias flag completions (`-h`, `--help`) and `plugins` alias subcommand parity (`agy plugins` matching `agy plugin`).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.4.8 to 1.4.9.

## [1.4.8] - 2026-10-28

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.4.8.
- Expanded flag drift checks in `scripts/drift-check.fish` for `mcp` subcommands (`disable`, `enable`, `list`, `remove`) and `remote-control` subcommands (`status`, `stop`).
- Expanded static verification in `scripts/verify-completions.fish` for flags (`-h`, `--help`) across `update`, `mcp` subcommands (`disable`, `enable`, `list`, `remove`), and `remote-control` subcommands (`status`, `stop`).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.4.7 to 1.4.8.

## [1.4.7] - 2026-10-25

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.4.7.
- Expanded flag drift checks in `scripts/drift-check.fish` for `agent`, `changelog`, and `models`.
- Expanded static verification in `scripts/verify-completions.fish` for `agent`, `changelog`, and `models` flags (`-h`, `--help`) and `agy help` positional subcommand completions.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.4.6 to 1.4.7.

## [1.4.6] - 2026-10-24

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.4.6.
- Expanded static test coverage in `scripts/verify-completions.fish` for `-h`/`--help` flags and `-h` short flags across `plugin validate`, `install`, `mcp add`, `mic-serve`, and `remote-control start`.

### Changed
- Aligned `agy plugin validate` `--strict` and `--json` descriptions in `completions/agy.fish` with official 1.4.6 `--help` output.
- Bumped tracked CLI version in `agy-version` from 1.4.5 to 1.4.6.

## [1.4.5] - 2026-10-23

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.4.5.
- Added short flag drift checks (`-c`, `-i`, `-p`) and subcommand short flag drift checks (`-H`, `-e`, `-t` on `mcp add`) in `scripts/drift-check.fish`.
- Added alias wrapper verification (`complete -c antigravity -w agy`, Test 14) in `scripts/verify-completions.fish`.
- Expanded test coverage in `scripts/verify-completions.fish` for top-level short flags (`-c`, `-i`, `-p`), `mcp add` short flags (`-H`, `-e`, `-t`), `plugin list` `--json` flag, and full model suite (13 models).

### Changed
- Bumped tracked CLI version in `agy-version` from 1.4.4 to 1.4.5.

## [1.4.4] - 2026-10-22

### Added
- Verified compatibility with Google Antigravity CLI (`agy`) v1.4.4.
- Added dynamic model options drift check (Test 6) in `scripts/drift-check.fish` validating `agy models` against `__fish_agy_known_models`.
- Added model completion test coverage (Test 13) in `scripts/verify-completions.fish`.
- Expanded flag and value verification across `install`, `mcp add`, `mic-serve`, and `remote-control start` in `scripts/verify-completions.fish`.

### Changed
- Bumped tracked CLI version in `agy-version` from 1.4.3 to 1.4.4.

## [1.4.3] - 2026-10-20

### Added
- Added `gemini-4-argon-high`, `gemini-4-argon-medium`, and `gemini-4-argon-low` to `--model` completion suggestions.
- Added `--strict` (`-d "Fail on warnings"`) and `--json` (`-d "Output validation report as JSON"`) flags to `agy plugin validate`.
- Added flag assertions for `agy plugin validate` in `scripts/verify-completions.fish`.
- Added `"plugin validate"` to `flag_checks` in `scripts/drift-check.fish`.
- Enhanced `__drift_parse_flags` in `scripts/drift-check.fish` to extract flags from inline usage lines (`[--flag]`).
- Positional command/executable completion for argument 2 of `agy mcp add <name> <commandOrUrl>`.
- Positional completion for `agy plugin install` (local directories and cached marketplace plugins).
- Positional completion for `agy plugin link` (available marketplace names and target directories).
- Multi-path cache directory discovery (`__fish_agy_cache_dir`) supporting environment overrides (`ANTIGRAVITY_CACHE_DIR`, `ANTIGRAVITY_APP_DATA_DIR`, `GEMINI_CLI_HOME`), CLI defaults, and XDG/OS standards.
- Preset duration suggestions for `--print-timeout` (`30s 1m 5m 10m 1h`).
- Cache and marketplace path health check (Test 5) in `scripts/drift-check.fish`.
- Positional completion and timeout preset regression checks in `scripts/verify-completions.fish` (expanded to 12 tests).
- Automated daily workflow for upstream release & drift checks (`.github/workflows/daily-check.yml`).
- Upstream release and changelog monitoring script (`scripts/check-upstream-release.fish`).
- Justfile task runner (`just all`, `just verify`, `just drift`, `just check-upstream`).
- Updated skill guide in `.agents/skills/update-completions/SKILL.md` detailing dynamic data sources, cache probing, and token count patterns.

### Changed
- Updated description for `agy plugin validate` to match upstream CLI: `"Check a plugin's manifest and files"`.
- Synced completions-kit upstream tooling with `gh` CLI API and automatic curl fallback.

## [1.3.5] - 2026-10-14

### Added
- Initial release of Fish completions for Google Antigravity CLI (`agy`) v1.3.5.
- Support for `agy` and alias `antigravity` (`complete -c antigravity -w agy`).
- Full coverage of all top-level flags:
  - `-c/--continue`, `--conversation`, `--dangerously-skip-permissions`, `--disable-slash-commands`
  - `--effort` (`low medium high xhigh max`)
  - `-i/--prompt-interactive`, `--input-format`, `--output-format` (`text json stream-json`)
  - `--json-schema`, `--log-file`, `--mode` (`accept-edits auto plan`)
  - `--model` (with descriptive completions for Gemini 3.8 and Claude models)
  - `--new-project`, `-p/--print`, `--print-timeout`, `--project`, `--prompt`
  - `--remote-control`, `--sandbox`, `--version`, `-h/--help`
  - `--add-dir` (directory completion), `--agent` (agent completion)
- Subcommand tree completions:
  - `mcp`: `add`, `remove`, `list`, `enable`, `disable` with dynamic server suggestions
  - `plugin` / `plugins`: `list`, `import`, `install`, `uninstall`, `enable`, `disable`, `validate`, `link` with dynamic plugin suggestions
  - `remote-control`: `start`, `status`, `stop` with `--name` and `--session`
  - `install`: `--dir`, `--skip-aliases`, `--skip-path`
  - `mic-serve`: `--addr`
  - `help`: dynamic completion of available subcommands
- Dynamic completion helpers:
  - `__fish_agy_conversations`: conversation IDs from `~/.gemini/antigravity-cli/conversations/*.db` with relative timestamps
  - `__fish_agy_agents`: available agents from `agy agents` and local workspaces
  - `__fish_agy_mcp_servers`, `__fish_agy_mcp_enabled_servers`, `__fish_agy_mcp_disabled_servers`: configured MCP servers
  - `__fish_agy_installed_plugins`, `__fish_agy_enabled_plugins`, `__fish_agy_disabled_plugins`: installed plugins from `agy plugin list --json`
- Verification suite (`scripts/verify-completions.fish`) with 10 static offline tests.
- Drift detection tool (`scripts/drift-check.fish`) comparing completions against `agy --help`.
- Update skill in `.agents/skills/update-completions/SKILL.md`.
