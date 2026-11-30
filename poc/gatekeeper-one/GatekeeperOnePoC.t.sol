// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import {Test} from "forge-std/Test.sol";
import {GatekeeperOne} from "../src/GatekeeperOne.sol";
import {GatekeeperOneAttack, GatekeeperOneAttackBuggy} from "../src/GatekeeperOneAttack.sol";

// Ethernaut 第 13 关 Gatekeeper One 的 Foundry PoC：
// 同一条攻击（帮手循环扫 gas 余数 + 从截断规则反推钥匙），
// 在本地复现用户已在 Remix + cast + Sepolia 上通关的打法。
// 另附两条针对 2026-11-26 编码事故的断言：
//   ① 钥匙在数据包里必须靠左放（bytes8 的对齐）；
//   ② 同值以数字类型打包时，全扫 8191 次仍静默失败、entrant 保持 0。
contract GatekeeperOnePoC is Test {
    GatekeeperOne target;
    GatekeeperOneAttack attacker;
    GatekeeperOneAttackBuggy buggy;

    function setUp() public {
        target = new GatekeeperOne();
        attacker = new GatekeeperOneAttack();
        buggy = new GatekeeperOneAttackBuggy();
    }

    // 从 tx.origin 的末 2 字节 + 截断规则现算钥匙：
    // 前 4 字节 12345678（不全为 0），第 5、6 字节 0000，末 2 字节 = tx.origin 末 2 字节。
    function _key() internal view returns (bytes8) {
        return bytes8(uint64(0x1234567800000000) + uint16(uint160(tx.origin)));
    }

    function testGatekeeperOneCleared() public {
        assertEq(target.entrant(), address(0));
        attacker.enter(address(target), _key());
        assertEq(target.entrant(), tx.origin);
    }

    function testKeyIsLeftAlignedInPayload() public view {
        bytes8 key = _key();
        bytes memory payload = abi.encodeWithSignature("enter(bytes8)", key);
        // 手工拼一份正确的包：选择器 + 钥匙靠左 + 24 字节 0 补位
        bytes memory expected = abi.encodePacked(bytes4(keccak256("enter(bytes8)")), key, bytes24(0));
        assertEq(payload, expected);
    }

    function testNumberTypedKeySilentlyFails() public {
        uint64 keyAsNumber = uint64(0x1234567800000000) + uint16(uint160(tx.origin));
        buggy.enter(address(target), keyAsNumber);
        // 循环跑满、交易不 revert（status 1），但 entrant 纹丝不动——静默失败
        assertEq(target.entrant(), address(0));
    }
}
