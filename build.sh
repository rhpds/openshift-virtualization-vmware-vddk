#!/bin/bash

SCRIPT_BASE_DIR=$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )

function usage() {
  echo "${0} -t IMAGE_TAG  [-b BASE_IMAGE] [-h]"
  echo ''
  echo '  -b: Base image to use for building the container image (Default: registry.access.redhat.com/ubi8/ubi-minimal:latest).'
  echo '  -c: Container runtime to produce the image (Default: podman).'
  echo '  -t: Tag to apply to the produced image.'
  echo ''
}

IMAGE_TAG=
BUILD_ARGS=""
CONTAINER_RUNTIME=podman

while getopts ":t:b:h" opt; do
  case ${opt} in
    b)
      BUILD_ARGS="--build-arg BASE_IMAGE=${OPTARG}"
      ;;
    c)
      CONTAINER_RUNTIME=${OPTARG}
      ;;
    t)
      IMAGE_TAG=${OPTARG}
      ;;
    h)
      usage
      exit 0
      ;;
    \?)
      echo "Invalid option: -$OPTARG" >&2
      usage
      exit 1
      ;;
  esac
done

if [ -z "${IMAGE_TAG}" ]; then
    echo "Error: IMAGE_TAG is required."
    echo

    usage

    exit 1
fi

VMWARE_VDDK_DIRECTORY=vmware-vix-disklib-distrib
VMWARE_VDDK_ARCHIVE_PATTERN="VMware-vix-disklib*.tar.gz"

# Check if compressed archive has been extracted
if [[ ! -d "$VMWARE_VDDK_DIRECTORY" ]]; then

    echo "VMware VDDK directory not found. Checking for archive..."
    VMWARE_VDDK_ARCHIVE_RESULTS=$(ls -dq ${SCRIPT_BASE_DIR}/${VMWARE_VDDK_ARCHIVE_PATTERN} 2>/dev/null)

    if [[ $? -ne 0 ]]; then
        echo "No VMware VDDK archive found in ${SCRIPT_BASE_DIR}. Please ensure the archive is present."
        exit 1
    fi

    if [[ `echo $VMWARE_VDDK_ARCHIVE_RESULTS | wc -l` -ne 1 ]]; then
        echo "No single VMware VDDK archive found matching pattern ${VMWARE_VDDK_ARCHIVE_PATTERN} in ${SCRIPT_BASE_DIR}."
        exit 1
    fi

    echo "Extracting VMware VDDK archive..."
    tar -xzf "${VMWARE_VDDK_ARCHIVE_RESULTS}" -C "${SCRIPT_BASE_DIR}"
    if [[ $? -ne 0 ]]; then
        echo "Failed to extract VMware VDDK archive."
        exit 1
    fi

fi

# Build the container image
echo "Building container image with tag: ${IMAGE_TAG}"
${CONTAINER_RUNTIME} build ${BUILD_ARGS} -t "${IMAGE_TAG}" "${SCRIPT_BASE_DIR}"
if [[ $? -ne 0 ]]; then
    echo "Failed to build container image."
    exit 1
fi

echo "Container image built successfully with tag: ${IMAGE_TAG}"