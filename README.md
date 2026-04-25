# 🏦 Bank Project (Solidity + Foundry)

## 📌 Overview

This project is a simple **decentralized banking smart contract** built with Solidity and tested using Foundry.

It allows users to:

* Deposit ETH
* Withdraw ETH
* Track account balances
* Manage multiple accounts using arrays and loops

---

## 🚀 Features

### ✅ Bank Contract (`BankProject1.sol`)

* Deposit Ether into the contract
* Withdraw Ether securely
* Balance tracking per user
* Reentrancy protection implemented
* Uses mapping for account storage

### 🔁 For Loop Contract (`ForLoop.sol`)

* Stores multiple accounts in a dynamic array
* Uses `for` loop to add multiple accounts at once
* Demonstrates struct + array usage

---

## 🛡️ Security

* Implements **Checks-Effects-Interactions pattern**
* Includes **Reentrancy Guard** to prevent attacks
* Input validation using `require()`

---

## 🧪 Testing (Foundry)

This project uses Foundry for testing.

### Test Coverage:

* ✅ Deposit functionality
* ✅ Withdraw functionality
* ✅ Insufficient balance revert
* ✅ Multiple transactions

### Run Tests:

```bash
forge test
```

---

## 🛠️ Tech Stack

* Solidity `^0.8.18`
* Foundry
* Forge Std Library

---

## 📂 Project Structure

```
bank-project/
│
├── src/
│   ├── BankProject1.sol
│   └── ForLoop.sol
│
├── test/
│   └── BankProjectTest.t.sol
│
├── lib/
├── foundry.toml
└── README.md
```

---

## ⚙️ Installation

Clone the repository:

```bash
git clone https://github.com/Odinaka12/bankProject.git
cd bank-project
```

Install dependencies:

```bash
forge install
```

Run tests:

```bash
forge test
```

---

## 📖 How It Works

### Deposit

Users send ETH to the contract:

```solidity
bank.deposit{value: 1 ether}();
```

### Withdraw

Users withdraw their balance:

```solidity
bank.withdraw(1 ether);
```

---

## 📌 Lessons Learned

* Understanding mappings and structs
* Writing secure smart contracts
* Preventing reentrancy attacks
* Writing unit tests with Foundry
* Using `vm.prank()` for testing different users

---


## 📜 License

MIT License
