# Shared mise volume: Sundae session pods mount one RWX volume at /mise, so a tool
# installed in one sandbox serves every sandbox and survives pod restarts.
if [ -d /mise ] && [ -w /mise ]; then
  : "${MISE_DATA_DIR:=/mise/data}"; export MISE_DATA_DIR
  : "${MISE_CACHE_DIR:=/mise/cache}"; export MISE_CACHE_DIR
  # Rust: mise records the install under MISE_DATA_DIR as a link to the cargo
  # bin dir. With the default ~/.rustup and ~/.cargo (one session's /sandbox),
  # that link is broken in every other session. Keep both on the volume too.
  # RUSTUP_HOME/CARGO_HOME also serve the rustup proxies when run outside a shim.
  : "${MISE_RUSTUP_HOME:=/mise/rustup}"; export MISE_RUSTUP_HOME
  : "${MISE_CARGO_HOME:=/mise/cargo}"; export MISE_CARGO_HOME
  : "${RUSTUP_HOME:=${MISE_RUSTUP_HOME}}"; export RUSTUP_HOME
  : "${CARGO_HOME:=${MISE_CARGO_HOME}}"; export CARGO_HOME
  # No installs as a side effect of running a tool: short-timeout probes (e.g.
  # pi-lens `cargo --version`, 3 s) killed a download half-way and left a
  # toolchain without rustc. Install explicitly with `mise install`.
  : "${MISE_NOT_FOUND_AUTO_INSTALL:=false}"; export MISE_NOT_FOUND_AUTO_INSTALL
  : "${RUSTUP_AUTO_INSTALL:=0}"; export RUSTUP_AUTO_INSTALL
  case ":${PATH}:" in
    *":${MISE_DATA_DIR}/shims:"*) ;;
    *) PATH="${MISE_DATA_DIR}/shims:${PATH}"; export PATH ;;
  esac
fi
