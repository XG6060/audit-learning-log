// SPDX-License-Identifier: MIT
pragma solidity ^0.8.2;

contract Vault {
    mapping(address => uint256) balances;

    function getNumber(address user) public view returns (uint256) {
        return (balances[user]);
    }

    function deposit() public payable {
        balances[msg.sender] += msg.value;
    }

    function withdraw(uint256 money) public {
        require(money <= balances[msg.sender], "Insufficient balance");   
        balances[msg.sender] = balances[msg.sender] - money;
	(bool callSuccess, ) = payable(msg.sender).call{value: money}("");
 	require(callSuccess, "Call failed");
    }
}
