#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
SPEC="$PROJECT_ROOT/packaging/fedora/pam_p11.spec"
VERSION=0.6.1
SOURCE="pam_p11-${VERSION}.tar.gz"
URL="https://github.com/OpenSC/pam_p11/releases/download/pam_p11-${VERSION}/${SOURCE}"
CHECKSUM="d28693587edfeeea2864af806245817532034c054183c3a9f9f84edec16b4b40"
RPM_TOP="${RPM_TOP:-$HOME/rpmbuild}"
OUTPUT_DIR="${SMARTCARD_BUILD_OUTPUT_DIR:-$(dirname "$PROJECT_ROOT")}"

for command in curl rpmbuild sha256sum; do
  if ! command -v "$command" >/dev/null 2>&1; then
    echo "Missing required command: $command" >&2
    exit 1
  fi
done

mkdir -p "$RPM_TOP"/{BUILD,BUILDROOT,RPMS,SOURCES,SPECS,SRPMS} "$OUTPUT_DIR"

if [ ! -f "$RPM_TOP/SOURCES/$SOURCE" ]; then
  curl -fL "$URL" -o "$RPM_TOP/SOURCES/$SOURCE"
fi

actual_checksum=$(sha256sum "$RPM_TOP/SOURCES/$SOURCE" | awk '{print $1}')
if [ "$actual_checksum" != "$CHECKSUM" ]; then
  echo "Checksum mismatch for $SOURCE" >&2
  echo "Expected: $CHECKSUM" >&2
  echo "Actual:   $actual_checksum" >&2
  exit 1
fi

cp "$SPEC" "$RPM_TOP/SPECS/"
rpmbuild -ba --define "_topdir $RPM_TOP" "$RPM_TOP/SPECS/pam_p11.spec"

cp "$RPM_TOP"/RPMS/*/pam_p11-*.rpm "$OUTPUT_DIR/"
cp "$RPM_TOP"/SRPMS/pam_p11-*.src.rpm "$OUTPUT_DIR/"
ls -1 "$OUTPUT_DIR"/pam_p11-*.rpm
