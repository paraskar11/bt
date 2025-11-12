// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
 * A simple Bank Account Smart Contract
 * Features:
 *  - Deposit Ether into your account
 *  - Withdraw Ether from your account
 *  - Check your account balance
 *  - Only the account owner can withdraw
 */

contract BankAccount {
    // Mapping of account balances
    mapping(address => uint256) private balances;

    // Deposit event
    event Deposited(address indexed account, uint256 amount);

    // Withdraw event
    event Withdrawn(address indexed account, uint256 amount);

    // Deposit money into your account
    function deposit() external payable {
        require(msg.value > 0, "Deposit amount must be greater than zero");
        balances[msg.sender] += msg.value;
        emit Deposited(msg.sender, msg.value);
    }

    // Withdraw money from your account
    function withdraw(uint256 amount) external {
        require(amount > 0, "Withdrawal amount must be greater than zero");
        require(balances[msg.sender] >= amount, "Insufficient balance");
        
        balances[msg.sender] -= amount;
        payable(msg.sender).transfer(amount);
        emit Withdrawn(msg.sender, amount);
    }

    // Check your account balance
    function getBalance() external view returns (uint256) {
        return balances[msg.sender];
    }
}



