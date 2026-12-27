# Building smartcard-tools

This is the general build overview. Platform-specific instructions are in the
linked guides below.

## Build targets

- Debian/Ubuntu binary or source packages: [doc/deb.md](./doc/deb.md)
- Fedora 45 `pam_p11` RPM build and authentication setup:
  [doc/fedora-pam-p11.md](./doc/fedora-pam-p11.md)

## Common build scripts

```bash
ls scripts/build*.sh
```

- `build-deps.sh` detects the host package manager and installs build
  dependencies.
- `build-deb.sh` builds Debian binary or source packages.
- `build-ppa-source.sh` prepares and builds signed Ubuntu PPA source packages.
- `build-pam-p11-rpm.sh` builds the upstream `pam_p11` RPM and source RPM.

## Build output

The build scripts may write artifacts to the repository parent directory or to
a directory selected through `SMARTCARD_BUILD_OUTPUT_DIR`:

```bash
export SMARTCARD_BUILD_OUTPUT_DIR=/tmp/smartcard-tools-build
mkdir -p "$SMARTCARD_BUILD_OUTPUT_DIR"
```

See the platform-specific guides for exact package names and installation
commands.
