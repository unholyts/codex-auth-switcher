# Codex Auth Switcher for Windows

Switch between your own Codex Desktop accounts by name or number. This fork of [TerminatedCable/codex-auth-switcher](https://github.com/TerminatedCable/codex-auth-switcher) adds numbered profiles, profile removal, and support for closing Codex when it stays in the system tray.

**Finish running tasks first.** Saving, switching, and restoring force-close Codex Desktop and its bundled workers. Run commands in a separate CMD or PowerShell window. Close standalone Codex CLI sessions first.

## Quick start

Requires Windows 10/11, Windows PowerShell 5.1, the Microsoft Store app and file-based ChatGPT sign-in. Run as a regular user.

1. Clone this repository or download and extract the ZIP to a folder you want to keep.
2. Open CMD in the repository folder and run `install.cmd`. It adds the repository's `bin` folder to your user PATH without administrator rights. You can also double-click `install.cmd` in Explorer.
3. Open a new CMD window from the Start menu and run `codex-auth list`. You can now use `codex-auth` from any directory. If you use Windows Terminal, close it completely before reopening it so it picks up the new PATH.
4. Sign in to Codex and run `codex-auth save Main`.
5. Sign in to another account and run `codex-auth save Second`. Signing out may invalidate a saved login. If prompted, sign in again and save under the same name.

The PATH entry points to this checkout. If you move or remove the folder, remove its old `bin` entry from your user PATH. Run `install.cmd` from the new location after moving it. To use the switcher without changing PATH, run `.\codex-auth.cmd` from the repository root.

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
