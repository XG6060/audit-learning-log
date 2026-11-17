// SPDX-License-Identifier: MIT
pragma solidity ^0.8.2;


import {Test} from "forge-std/Test.sol";
import {Vault} from "../src/Vault.sol";

contract VaultTest is Test {
    Vault vault;

    function setUp() public {
        vault = new Vault();
    }

    function testdeposit() public {
	address alice = makeAddr("alice");
	vm.deal(alice, 10 ether);
	vm.prank(alice);
	vault.deposit{value: 1 ether}();
        assertEq(vault.getNumber(alice), 1 ether);
    }

    function testMoreMoney() public {
        address alice = makeAddr("alice");
	vm.deal(alice, 10 ether);
	vm.prank(alice);
	vault.deposit{value: 1 ether}();
	vm.prank(alice);
	vm.expectRevert();
	vault.withdraw(100 ether);  
    }

    function testMappingNumber() public {
        address alice = makeAddr("alice");
	vm.deal(alice, 10 ether);
	vm.prank(alice);
	vault.deposit{value: 2 ether}();
	vm.prank(alice);
	vault.withdraw(1 ether);  
	assertEq(vault.getNumber(alice), 1 ether);
	assertEq(alice.balance, 9 ether);
    }

    function testNoMoney() public {
        address alice = makeAddr("alice");
	address bob = makeAddr("bob");
	vm.deal(alice, 10 ether);
	vm.prank(alice);
	vault.deposit{value: 2 ether}();
	vm.prank(bob);
	vm.expectRevert();
	vault.withdraw(1 ether);
    }

    function testWithdrawAll() public {
        address alice = makeAddr("alice");
	vm.deal(alice, 10 ether);
	vm.prank(alice);
	vault.deposit{value: 1 ether}();
	uint256 amount = vault.getNumber(alice);
	vm.prank(alice);
	vault.withdraw(amount);
	assertEq(vault.getNumber(alice), 0 ether);
    }

     function testSum() public{
	address alice = makeAddr("alice");
	address bob = makeAddr("bob");
	vm.deal(alice, 10 ether);
	vm.deal(bob, 10 ether);
	vm.prank(alice);
	vault.deposit{value: 2 ether}();
	vm.prank(bob);
	vault.deposit{value: 2 ether}();
	assertEq(vault.getNumber(alice) + vault.getNumber(bob), address(vault).balance);
	assertEq(address(vault).balance, 4 ether);
     }

      function testOne() public{
	address alice = makeAddr("alice");
	address bob = makeAddr("bob");
	vm.deal(alice, 10 ether);
	vm.deal(bob, 10 ether);
	vm.prank(alice);
	vault.deposit{value: 2 ether}();
	vm.prank(bob);
	vault.deposit{value: 2 ether}();
 	assertEq(vault.getNumber(alice), 2 ether);
	assertEq(vault.getNumber(bob), 2 ether);
	vm.prank(alice);
	vault.withdraw(1 ether);
	vm.prank(bob);
	vault.withdraw(1 ether);
	assertEq(vault.getNumber(alice), 1 ether);
	assertEq(vault.getNumber(bob), 1 ether);
     }

}
