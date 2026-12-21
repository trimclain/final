# Fast New Arch Linux Install

`final` is a script that automates the installation of Arch Linux. It is designed to be run in a live environment, such as from a USB drive, and requires an internet connection.

## Usage

```
curl -fsSL https://raw.githubusercontent.com/trimclain/final/main/install | bash
```

Run `./final` to install with the LTS kernel. To use the regular Arch kernel,
run `FINAL_KERNEL=linux ./final`. The installer selects the NVIDIA package for
the target kernel when it recognizes a supported NVIDIA GPU.

On UEFI systems, follow the installer prompts for dual boot. Review what
will be formatted before confirming.
