# Codex Auth Switcher for Windows

Switch between your own Codex Desktop accounts by name or number. This fork of [TerminatedCable/codex-auth-switcher](https://github.com/TerminatedCable/codex-auth-switcher) adds numbered profiles, profile removal, and support for closing Codex when it stays in the system tray.

**Finish running tasks first.** Saving, switching, and restoring force-close Codex Desktop and its bundled workers. Run commands in a separate CMD or PowerShell window. Close standalone Codex CLI sessions first.

## Quick start

Requires Windows 10/11, Windows PowerShell 5.1, the Microsoft Store app and file-based ChatGPT sign-in. Run as a regular user.

1. Download and extract this repository. Add its `bin` folder to your user PATH and open a new terminal. Alternatively, run `.\codex-auth.cmd` from the repository root.
2. Sign in to Codex and run `codex-auth save Main`.
3. Sign in to another account and run `codex-auth save Second`. Signing out may invalidate a saved login. If prompted, sign in again and save under the same name.

| Command | Action |
| --- | --- |
| `codex-auth` | Open the numbered picker |
| `codex-auth list` | Show profiles and mark the active one with * |
| `codex-auth switch 2` | Switch by current list number |
| `codex-auth switch Main` | Switch by name |
| `codex-auth remove 2` | Confirm deletion of the saved profile only |
| `codex-auth remove Second` | Remove by name |
| `codex-auth restore` | Restore the last encrypted rollback, even if the active file is missing or malformed |

Numbers change as profiles are added or removed. Use names for stable shortcuts and prefix numeric names with `@`, e.g. `@2`. Switching automatically updates the departing profile. Removing a profile keeps the active login and rollback intact. Save an active profile again before switching away from it.

Profiles share local settings and history. Windows DPAPI protects saved copies for the current Windows user. Never share login files or snapshots. See [Security](SECURITY.md) and [MIT license](LICENSE).
