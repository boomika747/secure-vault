# Sample Hardhat 3 Beta Project (`mocha` and `ethers`)

This project showcases a Hardhat 3 Beta project using `mocha` for tests and the `ethers` library for Ethereum interactions.

To learn more about the Hardhat 3 Beta, please visit the [Getting Started guide](https://hardhat.org/docs/getting-started#getting-started-with-hardhat-3). To share your feedback, join our [Hardhat 3 Beta](https://hardhat.org/hardhat3-beta-telegram-group) Telegram group or [open an issue](https://github.com/NomicFoundation/hardhat/issues/new) in our GitHub issue tracker.

## Project Overview

This example project includes:

- A simple Hardhat configuration file.
- Foundry-compatible Solidity unit tests.
- TypeScript integration tests using `mocha` and ethers.js
- Examples demonstrating how to connect to different types of networks, including locally simulating OP mainnet.

## Usage

### Running Tests

To run all the tests in the project, execute the following command:

```shell
npx hardhat test
```

You can also selectively run the Solidity or `mocha` tests:

```shell
npx hardhat test solidity
npx hardhat test mocha
```

### Make a deployment to Sepolia

This project includes an example Ignition module to deploy the contract. You can deploy this module to a locally simulated chain or to Sepolia.

To run the deployment to a local chain:

```shell
npx hardhat ignition deploy ignition/modules/Counter.ts
```

To run the deployment to Sepolia, you need an account with funds to send the transaction. The provided Hardhat configuration includes a Configuration Variable called `SEPOLIA_PRIVATE_KEY`, which you can use to set the private key of the account you want to use.

You can set the `SEPOLIA_PRIVATE_KEY` variable using the `hardhat-keystore` plugin or by setting it as an environment variable.

To set the `SEPOLIA_PRIVATE_KEY` config variable using `hardhat-keystore`:

```shell
npx hardhat keystore set SEPOLIA_PRIVATE_KEY
```

After setting the variable, you can run the deployment with the Sepolia network:

```shell
npx hardhat ignition deploy --network sepolia ignition/modules/Counter.ts
```
# Secure Vault with On-Chain Authorization

## Overview
This project implements a secure vault system using two smart contracts:
- SecureVault: Holds and transfers ETH
- AuthorizationManager: Validates and consumes withdrawal permissions

The vault never verifies signatures directly and relies fully on the authorization manager.

## Architecture
- Authorization is generated off-chain using ECDSA signatures
- Each authorization is bound to:
  - Vault address
  - Recipient address
  - Amount
  - Nonce
  - Chain ID
- Each authorization can be used exactly once

## Local Setup

### Requirements
- Node.js v18.x
- Hardhat v2
- ethers v5

### Install
```bash
npm install
Compile
npx hardhat compile

Run Local Chain
npx hardhat node

Console Interaction
npx hardhat console

Demo Flow

Deploy AuthorizationManager

Deploy SecureVault with AuthorizationManager address

Deposit ETH into vault

Create off-chain authorization (hash + signature)

Withdraw ETH using authorization

Reuse attempt fails (authorization consumed)

Security Guarantees

No double withdrawal

Authorization scoped to vault + chain

State updated before ETH transfer

Deterministic reverts on failure


---

## 📦 STEP 2: (Optional but GOOD) Save addresses

Create `deployment.txt`:



AuthorizationManager: 0x5FbDB2315678afecb367f032d93F642f64180aa3
SecureVault: 0x9fE46736679d2D9a65F0992F2272dE9f3c7fa6e0
Network: Hardhat (chainId 31337)