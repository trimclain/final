# final: Fast Install New Arch Linux

My Arch Linux installer. Run it from the official Arch ISO with an internet
connection.

> [!WARNING]
> A full-disk install erases the selected disk. Back up your data first.

## Usage

Boot the Arch ISO, connect to the internet, then run:

```sh
curl -fsSL https://raw.githubusercontent.com/trimclain/final/main/install | bash
./final
```

The installer asks for a username, password and disk, installs the rest
unattended, and offers to reboot at the end. It also clones
[trimclain/.dotfiles](https://github.com/trimclain/.dotfiles) and runs
`make` and `make install` in it as the new user.

To use the regular kernel instead of `linux-lts`, run `FINAL_KERNEL=linux ./final`.
After rebooting, connect to Wi-Fi with `nmtui`.

## Settings

Edit the settings at the top of `final` before running it. The main ones:

| Setting | Default | Options |
|---|---|---|
| `CHOSEN_DESKTOP` | `hyprland` | `hyprland`, `qtile`, `kde`, `xfce`, `awesome`, empty for none |
| `CHOSEN_FS` | `ext4` | `ext4`, `btrfs`, `luks` (encrypted Btrfs, asks for a passphrase at boot) |
| `LAPTOP` | `false` | `true` adds touchpad tapping, suspend on lid close and power profiles via `power-profiles-daemon` |
| `SUDO_NOPASSWD` | `true` | `false` requires a password for `sudo` |

## Dual boot

On UEFI, if Windows and an earlier Arch install share an EFI partition on
the selected disk, the installer offers to reformat only the Arch root and
keep Windows. If Windows is on another disk, it offers to add it to the GRUB
menu. Read each prompt before confirming.

## Troubleshooting

The full log is saved to `final.log` in the current directory and to
`/var/log/final.log` on the installed system. After a failed run, the
installer unmounts `/mnt`, so you can fix the problem and run it again.
