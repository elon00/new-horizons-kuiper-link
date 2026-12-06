import LeanVerify.Correctness
namespace LeanVerify
def new_horizons_kuiper_linkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (new_horizons_kuiper_linkMint new_horizons_kuiper_linkInit 2 (2 * new_horizons_kuiper_linkUnitCostWei)).isSome = true := by decide
example : new_horizons_kuiper_linkMint { new_horizons_kuiper_linkInit with locked := 2 } 1 new_horizons_kuiper_linkUnitCostWei = none := by decide
example : new_horizons_kuiper_linkAcceptOwner new_horizons_kuiper_linkInit 0 = none := by decide
end LeanVerify
