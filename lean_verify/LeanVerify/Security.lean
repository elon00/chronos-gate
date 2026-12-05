import LeanVerify.Invariants
namespace LeanVerify
theorem chronos_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chronos_gateMint st amt val = none := by
  simp [chronos_gateMint, hLock]

theorem chronos_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chronos_gateUnitCostWei) : chronos_gateMint st amt val = none := by
  unfold chronos_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem chronos_gate_zero_owner_rejected (st : ContractState) :
    chronos_gateAcceptOwner st 0 = none := by
  simp [chronos_gateAcceptOwner]
end LeanVerify
