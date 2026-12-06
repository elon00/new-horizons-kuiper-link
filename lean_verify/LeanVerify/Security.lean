import LeanVerify.Invariants
namespace LeanVerify
theorem new_horizons_kuiper_link_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : new_horizons_kuiper_linkMint st amt val = none := by
  simp [new_horizons_kuiper_linkMint, hLock]

theorem new_horizons_kuiper_link_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * new_horizons_kuiper_linkUnitCostWei) : new_horizons_kuiper_linkMint st amt val = none := by
  unfold new_horizons_kuiper_linkMint
  simp [Nat.not_le_of_lt hUnder]

theorem new_horizons_kuiper_link_zero_owner_rejected (st : ContractState) :
    new_horizons_kuiper_linkAcceptOwner st 0 = none := by
  simp [new_horizons_kuiper_linkAcceptOwner]
end LeanVerify
