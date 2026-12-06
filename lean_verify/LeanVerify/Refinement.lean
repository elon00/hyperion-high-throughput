import LeanVerify.Correctness
namespace LeanVerify
def hyperion_high_throughputInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperion_high_throughputMint hyperion_high_throughputInit 2 (2 * hyperion_high_throughputUnitCostWei)).isSome = true := by decide
example : hyperion_high_throughputMint { hyperion_high_throughputInit with locked := 2 } 1 hyperion_high_throughputUnitCostWei = none := by decide
example : hyperion_high_throughputAcceptOwner hyperion_high_throughputInit 0 = none := by decide
end LeanVerify
