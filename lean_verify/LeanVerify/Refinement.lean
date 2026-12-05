import LeanVerify.Correctness
namespace LeanVerify
def chronos_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chronos_gateMint chronos_gateInit 2 (2 * chronos_gateUnitCostWei)).isSome = true := by decide
example : chronos_gateMint { chronos_gateInit with locked := 2 } 1 chronos_gateUnitCostWei = none := by decide
example : chronos_gateAcceptOwner chronos_gateInit 0 = none := by decide
end LeanVerify
