import LeanVerify.Invariants
namespace LeanVerify
theorem honeypotx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : honeypotx_gateMint st amt val = none := by
  simp [honeypotx_gateMint, hLock]

theorem honeypotx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * honeypotx_gateUnitCostWei) : honeypotx_gateMint st amt val = none := by
  unfold honeypotx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem honeypotx_gate_zero_owner_rejected (st : ContractState) :
    honeypotx_gateAcceptOwner st 0 = none := by
  simp [honeypotx_gateAcceptOwner]
end LeanVerify
