import LeanVerify.Correctness
namespace LeanVerify
def escapex_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (escapex_gateMint escapex_gateInit 2 (2 * escapex_gateUnitCostWei)).isSome = true := by decide
example : escapex_gateMint { escapex_gateInit with locked := 2 } 1 escapex_gateUnitCostWei = none := by decide
example : escapex_gateAcceptOwner escapex_gateInit 0 = none := by decide
end LeanVerify
