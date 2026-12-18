# Yocto Scarthgap on Raspberry Pi 3 Model B+

A hands-on Embedded Linux project documenting the process of building and deploying a minimal Linux image with the Yocto Project for the Raspberry Pi 3 Model B+.

> **Status:** A `core-image-minimal` image has been built with BitBake, written to a microSD card, and booted on the Raspberry Pi 3 Model B+. Custom layer development and further image customization are planned next steps.

## Project goals

- Set up a containerized Yocto build environment.
- Configure Raspberry Pi 3 Model B+ as the target.
- Integrate the Raspberry Pi Board Support Package (BSP).
- Build a minimal Linux image with BitBake.
- Deploy and boot the generated image on physical hardware.
- Extend the image using a project-specific Yocto layer and custom recipes.

## Hardware

- Raspberry Pi 3 Model B+
- microSD card (16 GB used in the documented deployment)
- Compatible power supply
- HDMI display and keyboard for local console access (optional)

## Software and tools

| Component | Version / selection |
|---|---|
| Yocto Project / Poky | Scarthgap 5.0.20 |
| BitBake | 2.8.1 |
| Raspberry Pi BSP | `meta-raspberrypi` |
| Target machine | `raspberrypi3-64` |
| Image recipe | `core-image-minimal` |
| Linux kernel | 6.6.63 (reported by this build) |
| Container | Docker with Ubuntu 22.04 |
| Host OS | Ubuntu 26.04 |

## Build environment

The documented Docker setup mounts the host directory `~/yocto` at `/work` inside the container.

```text
/work/
├── layers/
│   ├── poky-scarthgap/
│   └── meta-raspberrypi-scarthgap/
└── build-scarthgap/
```

The full Poky and BSP source trees and build output are intentionally not stored in this repository.

### 1. Enter the Docker container

From the Ubuntu host (adjust the container name/user if yours differ):

```bash
docker start yocto-scarthgap
docker exec -it -u rayen yocto-scarthgap bash
```

### 2. Initialize the Yocto environment

Inside the container:

```bash
source /work/layers/poky-scarthgap/oe-init-build-env /work/build-scarthgap
```

Run this command in each new shell session before using BitBake.

### 3. Configure the target

Edit `/work/build-scarthgap/conf/local.conf`:

```conf
MACHINE = "raspberrypi3-64"
BB_NUMBER_THREADS = "4"
PARALLEL_MAKE = "-j 4"
```

See [conf/local.conf.example](conf/local.conf.example) for a safe template.

### 4. Verify the Raspberry Pi BSP layer

If the layer is not already configured, add it:

```bash
bitbake-layers add-layer /work/layers/meta-raspberrypi-scarthgap
bitbake-layers show-layers
```

### 5. Build the image

```bash
bitbake core-image-minimal
```

The first build downloads and compiles many components and may take considerable time.

### 6. Locate and flash the WIC image

The deployment directory is:

```text
/work/build-scarthgap/tmp/deploy/images/raspberrypi3-64/
```

Find the generated `.wic` or `.wic.bz2` disk image. For a compressed image, validate and decompress it:

```bash
bzip2 -t <image-name>.wic.bz2
bzip2 -dk <image-name>.wic.bz2
```

Use Raspberry Pi Imager's **Use Custom Image** option to write the uncompressed WIC image to the microSD card.

> **Warning:** Flashing erases the selected storage device. Double-check that the selected device is the microSD card, not your computer's internal drive.

Insert the card into the Raspberry Pi, connect power and boot. `core-image-minimal` is a console image; it does not include a graphical desktop.

## Repository structure

```text
.
├── README.md
├── LICENSE
├── .gitignore
├── conf/
│   └── local.conf.example
├── docs/
│   ├── architecture.md
│   └── installation.md
├── scripts/
│   ├── build.sh
│   └── enter-container.sh
└── screenshots/
    └── README.md
```

## Progress

- [x] Set up the containerized Yocto environment.
- [x] Configure `raspberrypi3-64`.
- [x] Integrate and verify the Raspberry Pi BSP layer.
- [x] Build `core-image-minimal` using BitBake.
- [x] Generate a WIC disk image.
- [x] Flash the image and boot it on Raspberry Pi 3 Model B+.
- [ ] Create a project-specific layer: `meta-rayen`.
- [ ] Develop and test a custom BitBake recipe.
- [ ] Add a custom application to the image.
- [ ] Explore kernel configuration and device tree customization.
- [ ] Evaluate OTA update integration (for example, RAUC).

## Scope and notes

This repository contains project documentation, configuration examples and helper scripts. It excludes full Yocto source trees, downloaded source archives, sstate cache, build directories and generated images.

Custom layers, recipes, kernel/bootloader customization and OTA integration are roadmap items, not completed features.

## References

- [Yocto Project documentation](https://docs.yoctoproject.org/)
- [Yocto Project releases](https://wiki.yoctoproject.org/wiki/Releases)
- [meta-raspberrypi](https://github.com/agherzan/meta-raspberrypi)
- [Raspberry Pi documentation](https://www.raspberrypi.com/documentation/)

## Author

Rayen Aribi — Embedded Systems Master's student, interested in Embedded Linux and Yocto engineering.

## License

Distributed under the MIT License. See [LICENSE](LICENSE).
