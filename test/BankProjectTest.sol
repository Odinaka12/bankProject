// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import "forge-std/Test.sol";
import "../src/BankProject1.sol";

contract BankProjectTest is Test {
    BankProject1 bank;

    address user = address(1);

    function setUp() public {
        bank = new BankProject1();
        vm.deal(user, 10 ether);
    }

    function testDeposit() public {
        vm.startPrank(user);

        bank.deposit{value: 1 ether}();
        uint256 balance = bank.getBalance();

        assertEq(balance, 1 ether);

        vm.stopPrank();
    }

    function testWithdraw() public {
        vm.startPrank(user);

        bank.deposit{value: 2 ether}();
        bank.withdraw(1 ether);

        uint256 balance = bank.getBalance();
        assertEq(balance, 1 ether);

        vm.stopPrank();
    }

    function testWithdrawFailIfInsufficient() public {
        vm.prank(user);

        vm.expectRevert("Insufficient balance");
        bank.withdraw(1 ether);
    }
}