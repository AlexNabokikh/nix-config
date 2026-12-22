# macOS configuration

My Apple silicon Mac setup, managed with [nix-darwin](https://github.com/nix-darwin/nix-darwin)
and [Home Manager](https://github.com/nix-community/home-manager).

![macOS desktop with AeroSpace](assets/screenshot.png)

## Setup

Clone the repository on a Mac with the Xcode Command Line Tools installed (`xcode-select --install`).
Before building, adjust the configuration for your machine:

1. In [flake.nix](flake.nix), set `hostName` to the output of `scutil --get LocalHostName`.
   This is how `darwin-rebuild` selects the configuration.
2. In [darwin/default.nix](darwin/default.nix), set `username` to the output of
   `id -un` and review the passwordless sudo rule.
3. In [home/git.nix](home/git.nix), replace the Git identity and OpenPGP signing key.

If Nix isn't installed, run `make install-nix` and open a new terminal.
From the repository root:

```sh
make check            # Build without activating
make darwin-rebuild   # First activation
```

`make darwin-rebuild` uses the flake's pinned version of nix-darwin for both
the first activation and subsequent rebuilds.

In **System Settings → Privacy & Security**, grant AeroSpace **Accessibility**
access and `/usr/bin/hidutil` **Input Monitoring** access. Use **⌘⇧G** in the
file chooser to enter the path. The [keyboard remaps](darwin/keyboard.nix)
target the built-in MacBook keyboard with a Polish layout.

After granting Input Monitoring, run the remapping agent again:

```sh
launchctl kickstart "gui/$(id -u)/org.nixos.keyboard-remap"
```

If the remaps still don't take effect, log out and back in.

Select the [dynamic wallpaper](assets/wallpaper.heic) manually in **System Settings → Wallpaper**.

## Making changes

- [darwin/](darwin/default.nix) configures Nix, macOS preferences,
  keyboard shortcuts, and [AeroSpace](darwin/aerospace.nix).
- [home/](home/default.nix) manages user packages, shell tools, [tmux](home/tmux.nix),
  [Neovim](home/neovim), and the [Alacritty](home/alacritty.nix) palette
  used by terminal applications.

Import new modules in the corresponding `default.nix` and add new files to Git
so the flake can see them.

```sh
make fmt              # Format Nix files
make check            # Build the system, including Home Manager
make darwin-rebuild   # Apply the changes
```

Use `make flake-update` to update pinned dependencies and `make help` to list all targets.

## License

MIT — see [LICENSE](LICENSE).
