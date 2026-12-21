# TODO

- [ ] **Separate home partition, kept on reinstall.** Detect the layout
  from the partition labels the installer writes (`ROOT`, `HOME`), reformat
  root and boot, and keep `/home` and the user's UID/GID.
- [ ] **Btrfs snapshots.** Snapper with a small retention limit and
  snapshots around package updates. Handle the separate `/boot` before
  relying on rollback.
