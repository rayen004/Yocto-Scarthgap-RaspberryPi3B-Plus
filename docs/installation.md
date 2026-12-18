# Environment Setup and Deployment

These instructions describe the environment used for the tested base build. Adjust paths and container details for your setup.

## Prerequisites

- Ubuntu host and Docker Engine
- Sufficient free disk space for Yocto downloads and build output
- Raspberry Pi 3 Model B+
- microSD card and card reader

## Enter the container

The documented container is named `yocto-scarthgap` and mounts the host directory `~/yocto` at `/work`.

```bash
docker start yocto-scarthgap
docker exec -it -u rayen yocto-scarthgap bash
```

## Initialize the build environment

Inside the container:

```bash
source /work/layers/poky-scarthgap/oe-init-build-env /work/build-scarthgap
```

Source this script again whenever you open a new shell.

## Configure and build

Set the following in the build directory's `conf/local.conf`:

```conf
MACHINE = "raspberrypi3-64"
BB_NUMBER_THREADS = "4"
PARALLEL_MAKE = "-j 4"
```

Verify that the BSP layer is present:

```bash
bitbake-layers show-layers
```

Build the image:

```bash
bitbake core-image-minimal
```

## Flash the result

Find the WIC image in:

```text
build-scarthgap/tmp/deploy/images/raspberrypi3-64/
```

If compressed as `.wic.bz2`, validate and decompress:

```bash
bzip2 -t <image-name>.wic.bz2
bzip2 -dk <image-name>.wic.bz2
```

In Raspberry Pi Imager, choose **Use Custom Image**, select the uncompressed `.wic` file, then select the microSD card.

**Flashing erases the selected device. Verify the target before confirming.**

## First boot

Insert the microSD card into the Raspberry Pi 3 Model B+, connect power and optionally connect HDMI and a keyboard. The minimal image is console-only; a graphical desktop is not expected.

## Troubleshooting

- If `bitbake-layers` is not found, initialize the Yocto environment in that shell.
- If BitBake reports locale issues, ensure `en_US.UTF-8` is generated in the container and set `LANG` and `LC_ALL` appropriately.
- If the display remains blank, check the monitor input and HDMI connection; a serial console can help inspect boot messages.
- Do not run concurrent BitBake builds in the same build directory.
