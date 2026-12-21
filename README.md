# Fast New Arch Linux Install

`final` is a script that automates the installation of Arch Linux. It is designed to be run in a live environment, such as from a USB drive, and requires an internet connection.

## Usage

```
curl -fsSL https://raw.githubusercontent.com/trimclain/final/main/install | bash
```

Run `./final` to install with the LTS kernel. To use the regular Arch kernel,
run `FINAL_KERNEL=linux ./final`. The installer selects the NVIDIA package for
the target kernel when it recognizes a supported NVIDIA GPU.

Use `./final --help` for usage or `./final --version` for the version.
Both exit without starting installation and can be run without root.

Set `LAPTOP=true` in the script to enable touchpad tapping and natural
scrolling on Xorg, and suspend on lid close or power-button press.
The default is `false`. Touchpad settings for Wayland belong in the
desktop's configuration.

When a desktop is selected, Xorg input defaults also use flat mouse
acceleration at speed `0.0`, and keyboard repeat with a 400 ms delay and
25 repeats per second. Wayland input settings remain desktop-specific.

Swap uses zram with zstd compression, sized at half of RAM up to 8 GiB.
It activates automatically at boot. No disk swapfile is created; hibernation
requires a separate disk swap and resume configuration.

When a desktop is selected, the installer also installs and enables the
`archlinux-simplyblack` SDDM theme. If theme setup fails, installation
continues with the default greeter.
Set `CHOSEN_DESKTOP` in `final` to `qtile`, `kde`, `xfce`, `hyprland`, or `awesome`
(an empty value skips desktop installation). The first login preselects
that desktop: Qtile, Xfce, and AwesomeWM use X11; KDE Plasma and Hyprland use Wayland.
Later logins remember the last selected session. Hyprland includes the
Quickshell dependencies and utilities, Kitty, and
desktop portals for screen sharing and file dialogs.
Qtile, Hyprland, and AwesomeWM build `brightnessctl` from upstream source for changes
newer than the packaged release, unless it is already installed.

The installer always clones `trimclain/.dotfiles` and runs `make`, then
`make install`, as the new user. This applies the configs and installs the
packages defined by the dotfiles Makefile. A failed setup prints a warning
and leaves details in `/var/log/final.log`.

On UEFI systems, follow the installer prompts for dual boot. Review what
will be formatted before confirming.

## Root filesystem

Set `CHOSEN_FS` in `final` to `ext4` (default), `btrfs`, or `luks`.
An empty value shows the filesystem menu. `luks` creates a LUKS2-encrypted
Btrfs root with `@` and `@home` subvolumes; `/boot` stays unencrypted.
The installer asks for a separate disk passphrase and prompts for it again
at boot. Keep that passphrase safe: it is not saved in the installed system.
With `USING_SSD=true`, encrypted volumes allow discard passthrough so TRIM
can reach the SSD. This exposes which blocks are unused on the encrypted disk.
Shared Windows EFI reinstalls currently use ext4, regardless of this setting.
