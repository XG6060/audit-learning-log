// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Ethernaut 第 10 关 Reentrance 的目标合约（按 0.6 原版逻辑等价重写）。
// 漏洞点：withdraw 先打钱、后扣账，且 call 的返回值只被一个空 if 检查，等于没检查。
// 注意：0.6 的减法下溢是静默绕回，0.8 默认会 revert；为与原版行为等价，扣账那句用 unchecked。
contract Reentrance {
    mapping(address => uint256) public balances;

    function donate(address _to) public payable {
        balances[_to] += msg.value;
    }

    function balanceOf(address _who) public view returns (uint256 balance) {
        return balances[_who];
    }

    function withdraw(uint256 _amount) public {
        if (balances[msg.sender] >= _amount) {
            (bool result, ) = msg.sender.call{value: _amount}("");
            if (result) {
                _amount;
            }
            unchecked {
                balances[msg.sender] -= _amount;
            }
        }
    }

    receive() external payable {}
}
