import LeanVerify.Invariants
namespace LeanVerify
theorem escapex_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : escapex_gateMint st amt val = none := by
  simp [escapex_gateMint, hLock]

theorem escapex_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * escapex_gateUnitCostWei) : escapex_gateMint st amt val = none := by
  unfold escapex_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem escapex_gate_zero_owner_rejected (st : ContractState) :
    escapex_gateAcceptOwner st 0 = none := by
  simp [escapex_gateAcceptOwner]
end LeanVerify
