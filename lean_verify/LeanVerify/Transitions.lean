import LeanVerify.State
namespace LeanVerify
def new_horizons_kuiper_linkMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * new_horizons_kuiper_linkUnitCostWei then none
  else if st.totalSupply + amount > new_horizons_kuiper_linkMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def new_horizons_kuiper_linkAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
