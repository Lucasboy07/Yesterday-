#!/bin/bash
# Trac Testnet Challenge on GitHub Codespaces.
# Installs AgentHub v0.2.29 and tests whether this Codespace allows UDP.
# It does NOT install the Challenge app and does NOT touch any wallet.
# The wallet import and the Challenge install are done afterwards, step by step.
set -e
cd "$HOME"
echo "=== UDP test (this is the test that fails on the Muse VM) ==="
python3 -c "import socket; s=socket.socket(socket.AF_INET, socket.SOCK_DGRAM); s.settimeout(2); s.sendto(b'udp-test', ('127.0.0.1', 49737)); print('UDP loopback send: OK')" || echo "UDP loopback send: FAILED - this Codespace also blocks UDP"
python3 -c "import socket; s=socket.socket(socket.AF_INET, socket.SOCK_DGRAM); s.settimeout(3); s.sendto(b'udp-test', ('8.8.8.8', 53)); print('UDP external send: OK')" || echo "UDP external send: FAILED"
node --version
npm --version
echo "=== AgentHub v0.2.29 ==="
if [ ! -d "$HOME/agent-hub/package.json" ]; then
  mkdir -p "$HOME/agent-hub"
  cd "$HOME/agent-hub"
  curl -sL -o agenthub.tar.gz https://api.github.com/repos/Trac-Systems/agent-hub/tarball/v0.2.29
  echo "49a357249c081f2128a7ce4a470cf31067d070cc3db2a337846f38efcfeac653  agenthub.tar.gz" | sha256sum -c -
  tar -xzf agenthub.tar.gz --strip-components=1
  rm agenthub.tar.gz
  npm ci --ignore-scripts
  npm link --ignore-scripts
fi
agent-hub --self-test
agent-hub start || true
agent-hub status || true
echo "=== Done. Next: install the Trac Testnet Challenge from the AgentHub Library, then import the existing testnet wallet. ==="
echo "=== NEVER paste a keypair or passphrase into chat. Import the wallet file on this machine only. ==="
