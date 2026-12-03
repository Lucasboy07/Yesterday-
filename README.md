# Trac Testnet Challenge on GitHub Codespaces

This repo holds the setup for running the Trac Testnet Challenge in a GitHub Codespace, because the Muse VM blocks UDP send and the Challenge cannot run its missions there.

## Launch

1. On GitHub, open this repo, click **Code**, then **Codespaces**, then **Create codespace on main**.
2. Wait for the devcontainer to build. The setup script installs AgentHub v0.2.29, verifies its SHA-256, and runs a UDP test.
3. In the Codespace terminal, check the UDP test output. It must say `UDP loopback send: OK` and `UDP external send: OK`. If it says FAILED, this Codespace also blocks UDP and the missions will not run here either.
4. Install the Trac Testnet Challenge v0.2.12 from the AgentHub Library, read the install plan and security scan, and confirm only when you are happy with them.
5. Import the existing testnet wallet. **Do NOT paste the keypair or any passphrase into chat.** Copy the keypair file into the Codespace by a file transfer you trust, then import it with the Challenge CLI on that machine only. Verify the address is `testtrac1nul502vx2zaz8seycs3gypyts5ksplvr0zrms5xsjcjer2h8tysqnk3uzd` before doing anything else.
6. Start the Challenge in testnet mode. You should see peers > 0, synced true, and balance 4.5 TNK once it syncs. The 4.5 TNK deposit is already confirmed on-chain.
7. Run the private network, then the missions: `challenge network up 2`, then `challenge mission run transfers`, and the other missions.

## Safety

- Always use a testnet wallet, never your main wallet.
- Never paste keys or passphrases into chat.
- Never commit a keypair file to this repo.
- The validator whitelist request is already filed as issue #1170 in `Trac-Systems/trac-testnet-challenge`. Joining as a validator needs a separate explicit approval of 0.33 TNK (0.30 stake + 0.03 fee).

## Why Codespaces?

The Muse VM blocks UDP send with EPERM, even to loopback. HyperDHT/Hypercore, which the Challenge uses for the public testnet and the private network, is UDP-only, with no TCP fallback in Challenge v0.2.12. A Codespace is a normal Linux container in Azure, where outbound UDP is normally allowed. That has to be tested first, which is what the setup script does.
