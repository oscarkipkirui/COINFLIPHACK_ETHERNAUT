# Ethernaut CoinFlip — Personal Notes

## Challenge Overview

- **Ethernaut Level:** CoinFlip
- **Network:** Sepolia Testnet
- **Goal:** Predict the outcome of the coin flip 10 times in a row.

The Ethernaut target contract generates a pseudo-random number using:

```solidity
uint256 blockValue = uint256(blockhash(block.number - 1));
uint256 coinFlip = blockValue / FACTOR;
bool side = coinFlip == 1 ? true : false;
```
