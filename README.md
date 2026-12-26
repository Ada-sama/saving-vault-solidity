# SavingVault Smart Contract
A multi-user, goal-based ETH savings vault built in Solidity. Users can create multiple named savings goals, fund each goal independently, and withdraw funds only once the target amount is reached.

## Features
- **Multiple Savings Goals: Each wallet address maintains its own isolated array of goals (name, targetAmount, savedAmount, withdrawn).
- **Targeted Deposits:** Fund specific goals by index using payable deposits.
- **Locked Withdrawals:** Funds remain locked until savedAmount >= targetAmount.
- **Single-Withdrawal Guarantee:** Prevents duplicate withdrawals on completed goals.

## Key Solidity Concepts & Security
- **Custom Data Structures:** Uses a Goal struct paired with mapping(address => Goal[]) public userGoals.
- **Gas-Efficient Custom Errors:** Replaces verbose require strings with custom errors:
- 'ZeroDeposit() - Reverts if a deposit is called with 0 wei.
- 'TargetNotReached() - Reverts if a withdrawal is attempted before hitting the target.
- 'GoalAlreadyWithdrawn() - Reverts if the goal has already been withdrawn.
- 'TransferFailed() - Reverts if the ETH transfer fails.
- **Checks-Effects-Interactions Pattern:** Validates conditions and updates withdrawn = true before transferring ETH via low-level .call{value: amount}("") to protect against reentrancy and state bugs.

## How to Test in Remix IDE
- Open Remix IDE (https://remix.ethereum.org/) and load SavingVault.sol.
- Compile using Solidity ^0.8.24 (or matching pragma version).
- Deploy the contract in the **Remix VM** environment (ensure Value is set to 0).
- **Create a goal:** Call createGoal with a name (e.g., "Laptop") and target in wei (e.g., 2000).
- **Deposit:** Set the **Value** field at the top of the Deploy panel to 2000 (Wei), then call deposit(0).
- **Check progress:** Call userGoals with your wallet address and index 0 to confirm savedAmount is 2000 and withdrawn is false.
- **Withdraw:** Reset the Value field back to 0, then call withdraw(0).
- **Verify:** Call userGoals again- withdrawn should now be true.

## Contract Structure
- SavingVault.sol - Core smart contract containing goal creation, deposit handling, custom errors, and safe withdrawal logic.