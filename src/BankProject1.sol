// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract BankProject1 {

    struct Account {
        address accountAddress;
        uint256 balance;
    }

    mapping(address => Account) public accounts;

    // 🔒 Reentrancy guard
    bool private locked;

    modifier nonReentrant() {
        require(!locked, "Reentrant call detected");
        locked = true;
        _;
        locked = false;
    }

    // Deposit Ether
    function deposit() public payable {
        require(msg.value > 0, "Deposit must be greater than 0");

        accounts[msg.sender].accountAddress = msg.sender;
        accounts[msg.sender].balance += msg.value;
    }

    // Withdraw Ether (SECURED)
    function withdraw(uint256 amount) public nonReentrant {
        require(accounts[msg.sender].balance >= amount, "Insufficient balance");

        // Effects
        accounts[msg.sender].balance -= amount;

        // Interaction
        (bool success, ) = payable(msg.sender).call{value: amount}("");
        require(success, "Transfer failed");
    }

    function getBalance() public view returns (uint256) {
        return accounts[msg.sender].balance;
    }
}