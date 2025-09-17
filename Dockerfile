FROM mcr.microsoft.com/devcontainers/rust:1-bookworm

USER root
RUN apt-get update && \
    apt-get install -y --no-install-recommends python3-venv pipx ca-certificates curl git && \
    rm -rf /var/lib/apt/lists/*

ARG USERNAME=vscode
ARG USER_HOME=/home/${USERNAME}
USER ${USERNAME}
ENV PATH=${USER_HOME}/.local/bin:${USER_HOME}/.foundry/bin:${PATH}

RUN pipx ensurepath --force && \
    pipx install solc-select && \
    solc-select install 0.8.29 && \
    solc-select use 0.8.29

RUN rustup toolchain install stable && \
    rustup default stable && \
    rustup target add wasm32-unknown-unknown

RUN cargo install --force cargo-stylus && \
    curl -L https://foundry.paradigm.xyz | bash && \
    ${USER_HOME}/.foundry/bin/foundryup
