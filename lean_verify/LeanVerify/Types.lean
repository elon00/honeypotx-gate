-- Grounded in honeypotx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def honeypotx_gateUnitCostWei : Nat := 100000
def honeypotx_gateMaxCap : Nat := 10000
def honeypotx_gateDecimals : Nat := 18
inductive HoneypotxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
