// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract ForLoop {
    struct Account {
        address accountAddress;
        uint256 balance;
    }

    Account[] public accounts;

    // Add multiple accounts using for loop
    function addAccounts(
        address[] memory _addresses,
        uint256[] memory _balances
    ) public {
        require(_addresses.length == _balances.length, "Length mismatch");

        for (uint256 i = 0; i < _addresses.length; i++) {
            accounts.push(
                Account({accountAddress: _addresses[i], balance: _balances[i]})
            );
        }
    }

    // Get total accounts
    function getAccountsCount() public view returns (uint256) {
        return accounts.length;
    }
}
