# Ensure that 'all' is the default target otherwise it will be the first target from Makefile.common.
all::

# Needs to be defined before including Makefile.common to auto-generate targets
DOCKER_REPO  ?= prometheuscommunity
# quay.io/prometheus/busybox-linux-riscv64 does not exist, so riscv64 images cannot be built.
DOCKER_ARCHS ?= amd64 arm64 armv7 ppc64le s390x

include Makefile.common

DOCKER_IMAGE_NAME       ?= elasticsearch-exporter
