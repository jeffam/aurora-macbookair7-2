# https://just.systems

sync-template:
    git fetch --all
    git merge template/main --allow-unrelated-histories

check-kernel-version:
    podman run --rm --pull=always --entrypoint rpm ghcr.io/ublue-os/aurora-dx:latest -q kernel-core kernel-devel kernel-modules-core

check-akmods-version:
    podman create --pull=always --name akmods-inspect ghcr.io/ublue-os/akmods:main-45
    podman export akmods-inspect | tar -tf - | grep -E '^rpms/|kernel.*rpm'
    podman rm akmods-inspect
