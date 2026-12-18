# Build Architecture

The project uses the Yocto Project build system to generate a Linux image for the Raspberry Pi 3 Model B+.

```text
Ubuntu 26.04 host
       |
       | Docker
       v
Ubuntu 22.04 development container
       |
       +-- Poky / BitBake (Scarthgap)
       +-- meta-raspberrypi (BSP layer)
       +-- build-scarthgap
              |
              +-- MACHINE = raspberrypi3-64
              +-- core-image-minimal
                       |
                       v
                    WIC image
                       |
                       v
                  microSD card
                       |
                       v
                Raspberry Pi 3 B+
```

## Components

- **Poky:** Reference distribution and metadata for the Yocto build.
- **BitBake:** Executes tasks described by recipes and metadata.
- **meta-raspberrypi:** Board Support Package layer with Raspberry Pi-specific metadata.
- **Machine configuration:** Selects `raspberrypi3-64` as the target hardware.
- **core-image-minimal:** Produces a small console-oriented Linux image.
- **WIC:** Creates a partitioned disk image suitable for removable media.

## Source and build separation

Poky and BSP source trees are kept outside this Git repository. Build output, downloads, shared-state cache and generated images are also excluded from version control.

The project-specific layer (`meta-rayen`), custom recipes, kernel modifications and OTA integration are future extensions.
