# Vault 金库合约（第 2 周③）

最小规格的存取款金库：deposit 记账、withdraw 先扣账后用 call 打钱、超额取款 revert，不设 owner。

- src/Vault.sol — 合约本体（亲手写）
- test/VaultTest.t.sol — 单元测试 7 条，覆盖任务单八项（存、取、取尽、超额 revert、陌生人取款 revert、账本与实持对账、两人互不影响等）

验证：forge test 7 passed, 0 failed（2026-11-17，本地实跑）
