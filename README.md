# Skye Daniela Linux

**Aurora 0.2** lleva el nombre de la mascota de mi hermana menor. Es una distribución basada en Debian 13 (Trixie) con KDE Plasma 6, Firefox ESR, LibreOffice y una bienvenida en español. La ISO permite explorar el escritorio y también instalar el sistema con Calamares.

El escritorio usa **Skye bajo la aurora** como fondo inicial. El logo de Skye identifica el menú de aplicaciones, la bienvenida y el instalador. Los demás fondos se encuentran en `/usr/share/backgrounds/skye-daniela` y se pueden elegir desde las preferencias del escritorio de Plasma.

## Elegir la ISO

| Arquitectura | Equipo | Estado |
| --- | --- | --- |
| [ARM64 (`aarch64`)](https://github.com/SsamirNunez360/skye-daniela-linux/releases/tag/v0.2.0) | Mac con Apple Silicon, en VMware Fusion | Instalación y arranque desde disco comprobados |
| [AMD64 (`x86_64`)](https://github.com/SsamirNunez360/skye-daniela-linux/releases/tag/v0.2.0-amd64-preview.1) | Laptop o PC de 64 bits con procesador Intel o AMD | Edición preliminar. Entradas BIOS y UEFI comprobadas. Prueba en laptop física pendiente |

La ISO AMD64 se descarga en dos partes. Reúne ambas y comprueba la suma SHA-256 siguiendo las instrucciones de su página de descarga antes de preparar el USB de arranque.

## Instalar Aurora ARM64 en VMware Fusion

1. En VMware Fusion para Apple Silicon, crea una máquina virtual ARM64 con firmware UEFI, 6 GB de memoria y un disco virtual de al menos 24 GB. Conecta la ISO ARM64 como unidad óptica.
2. Arranca desde la ISO y selecciona la sesión en vivo. Abre **Instalar Skye Daniela Linux** desde el menú de Plasma.
3. Selecciona el idioma y el teclado, revisa el disco de destino y crea tu cuenta. La opción **Borrar disco** elimina los datos del disco seleccionado.
4. Cuando finalice la instalación, desconecta la ISO y reinicia desde el disco virtual. Entra con la cuenta que creaste.

La sesión en vivo usa español y teclado latinoamericano. Sus cambios se pierden al apagar. El sistema instalado usa la configuración elegida en Calamares y recibe actualizaciones de los repositorios de Debian 13.

## Generar la ISO

Usa Debian 13 con conexión a Internet y unos 20 GB libres. El script detecta la arquitectura del entorno. ARM64 está orientada a máquinas virtuales UEFI como Fusion en Apple Silicon. AMD64 incluye arranque por BIOS y UEFI.

```sh
sudo apt update
sudo apt install live-build debootstrap xorriso squashfs-tools
./build.sh
```

Para construir AMD64 en GitHub, ejecuta el flujo **Construir ISO AMD64** desde la pestaña **Actions**. El flujo usa un entorno x86-64 y comprueba que la imagen incluya entradas de arranque BIOS y UEFI.

La ISO y su suma SHA-256 se guardan en `dist/`. Si falla la construcción, el script indica el directorio de trabajo en `/var/tmp/`.

## Personalizar Aurora

- Edita [los paquetes](config/package-lists/skye-desktop.list.chroot) para elegir las aplicaciones.
- Cambia [la configuración de Plasma](config/includes.chroot/etc/xdg/kdeglobals) y [el fondo inicial](config/includes.chroot/usr/share/skye-daniela/iniciar-plasma).
- Edita [la bienvenida](config/includes.chroot/usr/share/skye-daniela/bienvenida.txt) y [la marca de Calamares](config/includes.chroot/etc/calamares/branding/skye-daniela/branding.desc).
- Consulta el [logo original en PNG](config/includes.chroot/usr/share/skye-daniela/logo.png) y el [icono para el escritorio](config/includes.chroot/usr/share/icons/hicolor/256x256/apps/skye-daniela.png).
- Cambia [la identidad del sistema](config/includes.chroot/usr/share/skye-daniela/os-release) al preparar una nueva versión.

El proyecto usa [Debian Live](https://live-team.pages.debian.net/live-manual/html/live-manual.es.html), [KDE Plasma](https://develop.kde.org/docs/plasma/) y [Calamares](https://packages.debian.org/trixie/calamares-settings-debian).
