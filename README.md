# weak-rng sweep (CVE-2026-71851 class)

## Secrets

This repo contains code and the victim address set only. No mnemonic, private key,
keystore, sweep destination, GitHub token, or `hits_live.csv` is committed. Workflow
artifacts contain only scheme, seed, entropy and address. Private keys are derived
locally after download.


Research tool: enumerates PRNG schemes x uint32 seeds, derives BIP39 wallets,
checks membership against a victim address set (defensive research, illbloom-style).

Schemes: 0-10 (illbloom: MT19937/glibc/Java/LCG/xorshift), 11-13 (glibc-31 LCG),
14-15 (crypto-js 3.3.0 WordArray.random MWC port, byte-verified vs node).

Run: Actions -> mwc-sweep -> Run workflow.
