# syntax=docker/dockerfile:1

ARG MINIFORGE_VERSION=26.1.1-2
ARG UBUNTU_VERSION=24.04
ARG CONDA_ENV_PATH=/opt/conda/envs/pyopenms

FROM condaforge/miniforge3:${MINIFORGE_VERSION} AS builder

ARG CONDA_ENV_PATH

ARG PYTHON_VERSION=3.13
ARG PYOPENMS_WHEEL=pyopenms-3.7.0.dev20261213-cp311-abi3-manylinux_2_34_x86_64.whl
ARG PYOPENMS_WHEEL_SHA256=da9b3f475b1a6332b49f079e22ab1cd6d3ceb764d048bbde83f203d9062ba195

RUN mamba create -qy -p ${CONDA_ENV_PATH} \
    -c conda-forge \
    python=${PYTHON_VERSION} \
    pip \
    matplotlib \
    seaborn && \
    ${CONDA_ENV_PATH}/bin/python -m pip install --no-cache-dir \
        "https://pypi.openms.de/packages/${PYOPENMS_WHEEL}#sha256=${PYOPENMS_WHEEL_SHA256}" && \
    mamba clean -afy

# Deploy the target tools into a base image
FROM ubuntu:${UBUNTU_VERSION} AS final

ARG CONDA_ENV_PATH

COPY --from=builder ${CONDA_ENV_PATH} ${CONDA_ENV_PATH}

ENV CONDA_ENV_PATH="${CONDA_ENV_PATH}" \
    PATH="${CONDA_ENV_PATH}/bin:${PATH}"

# Add a new user/group called bldocker
RUN groupadd -g 500001 bldocker && \
    useradd -r -u 500001 -g bldocker bldocker

# Change the default user to bldocker from root
USER bldocker

RUN python3 - <<'PY'
from pyopenms import BrukerTimsFile

reader = BrukerTimsFile()
assert callable(getattr(reader, "transform", None)), "BrukerTimsFile.transform is missing"
config = BrukerTimsFile.Config()
for field in ("load_ms2", "frame_id_min", "frame_id_max"):
    assert hasattr(config, field), f"BrukerTimsFile.Config.{field} is missing"
PY

LABEL   maintainer="Chenghao Zhu <czhu@sbpdiscovery.org>" \
        org.opencontainers.image.source=https://github.com/TheBoutrosLab/docker-pyOpenMS
