# Building Debian packages

This guide covers local Debian/Ubuntu packages and Launchpad PPA source
packages for smartcard-tools.

## Prerequisites

Install the Debian build tooling:

```bash
sudo apt install dpkg-dev debhelper build-essential fakeroot
```

## Build a local package

Build a binary package from the repository:

```bash
chmod +x ./scripts/build-deb.sh
./scripts/build-deb.sh
```

This runs `dpkg-buildpackage -us -uc -b` using the metadata in
[`debian/`](../debian).

To build a source package instead:

```bash
./scripts/build-deb.sh --source
```

To increment the patch version in `debian/changelog` before building:

```bash
./scripts/build-deb.sh --bump
```

## Build output

The build scripts check for a per-user config file at:

- `$XDG_CONFIG_HOME/smartcard-tools/ppa.env`, or
- `~/.config/smartcard-tools/ppa.env`

Set `SMARTCARD_BUILD_OUTPUT_DIR` to redirect built artifacts:

```bash
mkdir -p ~/.config/smartcard-tools
cat > ~/.config/smartcard-tools/ppa.env <<'EOF'
SMARTCARD_BUILD_OUTPUT_DIR=/tmp/smartcard-tools-build
EOF
```

Resolve the current output configuration without building:

```bash
./scripts/build-deb.sh --print-config
```

By default, packages are written to the repository parent directory.

## Build a PPA source package

For a signed Launchpad PPA source package, specify the target Ubuntu series:

```bash
./scripts/build-ppa-source.sh --series resolute
```

The script rewrites the first changelog entry into a PPA-compatible version,
builds the signed source package, and prints the matching `dput` command.
Available series include `noble`, `jammy`, and other series supported by the
PPA.

## Install and enable

After building, install the package with:

```bash
sudo apt install ../smartcard-tools_*_$(dpkg --print-architecture).deb
```

The package post-installation script enables the shipped smartcard PAM profile:

```bash
pam-auth-update --package --enable smartcard-p11-fallback
```
