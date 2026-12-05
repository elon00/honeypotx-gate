import LeanVerify.Correctness
namespace LeanVerify
def honeypotx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (honeypotx_gateMint honeypotx_gateInit 2 (2 * honeypotx_gateUnitCostWei)).isSome = true := by decide
example : honeypotx_gateMint { honeypotx_gateInit with locked := 2 } 1 honeypotx_gateUnitCostWei = none := by decide
example : honeypotx_gateAcceptOwner honeypotx_gateInit 0 = none := by decide
end LeanVerify
