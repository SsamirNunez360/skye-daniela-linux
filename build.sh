#!/bin/sh
set -eu

if [ "${1:-}" = --help ]; then
    printf 'Uso: %s\nGenera la ISO para la arquitectura del equipo en Debian 13.\n' "$0"
    exit 0
fi

if [ "$#" -ne 0 ]; then
    printf 'Consulta %s --help.\n' "$0" >&2
    exit 2
fi

if [ "$(uname -s)" != Linux ] || [ ! -r /etc/os-release ]; then
    printf 'La ISO se construye en Debian 13, en una máquina virtual o física. Consulta README.md.\n' >&2
    exit 1
fi

. /etc/os-release
if [ "${ID:-}" != debian ] || [ "${VERSION_CODENAME:-}" != trixie ]; then
    printf 'Ejecuta este script desde Debian 13 (trixie).\n' >&2
    exit 1
fi

if ! command -v lb >/dev/null 2>&1; then
    printf 'Falta live-build. Consulta la instalación de dependencias en README.md.\n' >&2
    exit 1
fi

architecture=$(dpkg --print-architecture)
case "$architecture" in
    amd64)
        bootloaders='grub-pc grub-efi'
        firmware_chroot=true
        installer_grub='grub-efi-amd64-bin grub-pc-bin'
        ;;
    arm64)
        bootloaders='grub-efi'
        firmware_chroot=false
        installer_grub='grub-efi-arm64-bin'
        ;;
    *)
        printf 'Arquitectura fuera del alcance de esta edición: %s\n' "$architecture" >&2
        exit 1
        ;;
esac

as_root() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    else
        sudo "$@"
    fi
}

project_dir=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
version=$(
    . "$project_dir/config/includes.chroot/usr/share/skye-daniela/os-release"
    printf '%s\n' "$VERSION_ID"
)
image_name="skye-daniela-linux-$version"
build_dir=$(mktemp -d /var/tmp/skye-daniela.XXXXXXXX)
dist_dir="$project_dir/dist"
mkdir -p "$dist_dir"

printf 'Directorio de construcción: %s\n' "$build_dir"
cd "$build_dir"
cp -R "$project_dir/config" .
for package in $installer_grub; do
    printf '%s\n' "$package"
done > config/package-lists/skye-grub.list.chroot

lb config \
    --ignore-system-defaults \
    --mode debian \
    --distribution trixie \
    --architectures "$architecture" \
    --linux-flavours "$architecture" \
    --archive-areas 'main non-free-firmware' \
    --firmware-chroot "$firmware_chroot" \
    --binary-image iso-hybrid \
    --bootloaders "$bootloaders" \
    --debian-installer none \
    --image-name "$image_name" \
    --iso-application 'Skye Daniela Linux' \
    --iso-publisher 'Skye Daniela Linux' \
    --iso-volume "Skye Daniela Linux $version" \
    --bootappend-live 'boot=live components quiet hostname=skye-daniela username=skye user-fullname=Skye locales=es_MX.UTF-8 keyboard-layouts=latam'

as_root lb build

set -- "$image_name"*.iso
if [ "$#" -ne 1 ] || [ ! -s "$1" ]; then
    printf 'No se encontró la ISO esperada en %s.\n' "$build_dir" >&2
    exit 1
fi

output_name="$image_name-$architecture.iso"
mv -- "$1" "$dist_dir/$output_name"
(
    cd "$dist_dir"
    sha256sum -- "$output_name" > "$output_name.sha256"
)

printf 'ISO generada: %s\n' "$dist_dir/$output_name"
as_root lb clean --purge
