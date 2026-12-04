import LeanVerify.Correctness
namespace LeanVerify
def radiantInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (radiantMint radiantInit 2 (2 * radiantUnitCostWei)).isSome = true := by decide
example : radiantMint { radiantInit with locked := 2 } 1 radiantUnitCostWei = none := by decide
example : radiantAcceptOwner radiantInit 0 = none := by decide
end LeanVerify
