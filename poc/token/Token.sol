// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// Ethernaut 第 5 关 Token 的目标合约，0.8 等价改写：
// 原版是 ^0.6.0，算术默认静默回绕；0.8 默认溢出 revert，
// 故把 transfer 里的运算放进 unchecked{} 复现原版的回绕行为，其余逐行对应。
contract Token {
    mapping(address => uint256) balances;
    uint256 public totalSupply;

    constructor(uint256 _initialSupply) {
        balances[msg.sender] = totalSupply = _initialSupply;
    }

    function transfer(address _to, uint256 _value) public returns (bool) {
        unchecked {
            require(balances[msg.sender] - _value >= 0);
            balances[msg.sender] -= _value;
            balances[_to] += _value;
        }
        return true;
    }

    function balanceOf(address _owner) public view returns (uint256 balance) {
        return balances[_owner];
    }
}
