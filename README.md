# OpenShift Virtualization VMware VDDK Image

Produces a [VMware Virtual Disk Development Kit (VDDK) image](https://docs.redhat.com/en/documentation/migration_toolkit_for_virtualization/2.8/html-single/installing_and_using_the_migration_toolkit_for_virtualization/index#creating-vddk-image_mtv) for use with OpenShift Virtualization.

## Producing an Image

Use the following steps to produce a VDDK Image

1. Clone the repository and launch a terminal and navigate into the cloned directory
2. [Download the VMware VDDK version 8](https://developer.vmware.com/web/sdk/8.0/vddk) and place the downloaded archive into the cloned repository.
3. Run `build.sh` script to produce the image. Reference the parameters that can be provided to the script in the [section below](#script-parameters).

```shell
./build.sh -t <image_tag>
```

4. Push the resulting image to an image registry

## Script Parameters

The following parameters can be provided when running the `build.sh` script

| Flag | Description | Required | Default |
| ---- | ----------- | ----| ------- |
| `-b` | Base image to build from | **No** | `registry.access.redhat.com/ubi8/ubi-minimal:latest` |
| `-c` | Container runtime | **No** | `podman` |
| `-t` | Base image to build from | **Yes** |  |
