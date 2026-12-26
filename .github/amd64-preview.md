Edición preliminar para laptops y PC de 64 bits con procesador Intel o AMD (x86-64). Incluye KDE Plasma 6, el tema de Skye Daniela y el instalador Calamares.

GitHub Actions verificó la suma SHA-256 de la ISO y comprobó que contiene entradas de arranque BIOS y UEFI. La instalación y el arranque en una laptop física están pendientes de prueba.

## Descargar y reconstruir la ISO

Descarga los dos archivos `.part-aa` y `.part-ab` y el archivo `.iso.sha256` en la misma carpeta. Para crear el USB de arranque, usa la ISO reunida.

En Linux o macOS, abre una terminal en esa carpeta y ejecuta:

```sh
cat skye-daniela-linux-0.2-amd64.iso.part-aa skye-daniela-linux-0.2-amd64.iso.part-ab > skye-daniela-linux-0.2-amd64.iso
```

Comprueba la suma con `sha256sum -c skye-daniela-linux-0.2-amd64.iso.sha256` en Linux o `shasum -a 256 -c skye-daniela-linux-0.2-amd64.iso.sha256` en macOS.

En Windows, ejecuta lo siguiente desde Símbolo del sistema (cmd) en esa carpeta:

```bat
copy /b skye-daniela-linux-0.2-amd64.iso.part-aa+skye-daniela-linux-0.2-amd64.iso.part-ab skye-daniela-linux-0.2-amd64.iso
certutil -hashfile skye-daniela-linux-0.2-amd64.iso SHA256
type skye-daniela-linux-0.2-amd64.iso.sha256
```

Las dos sumas SHA-256 que muestra Windows deben coincidir.

[Registro de construcción](https://github.com/SsamirNunez360/skye-daniela-linux/actions/runs/51979029117)
