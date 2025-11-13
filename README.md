# Ethernaut — CoinFlip (CoinFlipHack)

This repository contains my Foundry solution for the **Ethernaut CoinFlip** challenge.

> **Important:** The Ethernaut target contract instance used for the challenge was deployed by the Ethernaut web platform on Sepolia. This repository contains the exploit contract and Foundry scripts I wrote that interact with that Ethernaut-deployed target.

## What’s in this repo

- `src/`
  - `CoinFlipHack.sol` — exploit contract (calls the Ethernaut target and predicts flips).
  - `ICoinFlip.sol` — minimal interface for the Ethernaut target.
- `script/`
  - `DeployCoinFlipHack.s.sol` — deploy script (Foundry).
  - `FlipOnce.s.sol` — one-flip-per-run script (Foundry).
- `test/` — optional local tests (if present).
- `README.md` — this document.

## Summary of the exploit

The challenge computes "randomness" deterministically from on-chain values. The exploit contract reconstructs the same value and calls `flip()` with the predicted outcome. Ethernaut’s target rejects more than one flip per block (`require(block.number != lastBlock)`), so when running against Sepolia we must send one transaction per block.

## Sepolia deployment & run proof

- My deployed exploit contract on Sepolia (the contract we deployed from this repo):  
  `HACK_CONTRACT_ADDRESS = 0xYOUR_DEPLOYED_HACK_ADDRESS`

- Example transaction hashes (runs that succeeded / mined):
  - `TX_HASHES = ["0x...", "0x...", "0x..."]`

(Replace the placeholders above with the real address and tx hashes before publishing.)

## How to reproduce (Foundry only)

1. Ensure Foundry is installed and built:
   ```bash
   forge install
   forge build
   ```
