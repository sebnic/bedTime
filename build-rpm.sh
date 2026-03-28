#!/usr/bin/env bash
set -e

NAME="bedtime"
VERSION="1.0"
BUILD_DIR="$HOME/rpmbuild"
TARBALL="${NAME}-${VERSION}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Création de la structure rpmbuild..."
mkdir -p "$BUILD_DIR"/{BUILD,RPMS,SOURCES,SPECS,SRPMS}

echo "==> Création de l'archive source..."
rm -rf "/tmp/$TARBALL"
mkdir -p "/tmp/$TARBALL"
cp -r "$SCRIPT_DIR/src" "/tmp/$TARBALL/"
tar -czf "$BUILD_DIR/SOURCES/${TARBALL}.tar.gz" -C /tmp "$TARBALL"
rm -rf "/tmp/$TARBALL"

echo "==> Copie du fichier spec..."
cp "$SCRIPT_DIR/${NAME}.spec" "$BUILD_DIR/SPECS/"

echo "==> Build du RPM..."
rpmbuild -ba "$BUILD_DIR/SPECS/${NAME}.spec"

echo ""
echo "✅  RPM généré dans : $BUILD_DIR/RPMS/noarch/"
ls "$BUILD_DIR/RPMS/noarch/${NAME}"*.rpm 2>/dev/null || true
echo ""
echo "Pour installer :"
echo "  sudo dnf install $BUILD_DIR/RPMS/noarch/${TARBALL}-1.*.noarch.rpm"
