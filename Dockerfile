FROM ghcr.io/astral-sh/uv:debian-slim

RUN --mount=type=cache,target=/var/lib/apt,sharing=locked \
    --mount=type=cache,target=/var/cache/apt,sharing=locked \
    apt-get update && apt-get install -y curl gcc-arm-none-eabi

RUN curl -fsSL https://install.qmk.fm | sh -s -- --confirm --skip-uv

WORKDIR /qmk_firmware

RUN qmk setup --home . --yes

# Vial
RUN git clone https://github.com/vial-kb/vial-qmk.git /vial-qmk \
  && cd /vial-qmk && make git-submodule

COPY entrypoint.sh /

ENTRYPOINT ["/entrypoint.sh"]