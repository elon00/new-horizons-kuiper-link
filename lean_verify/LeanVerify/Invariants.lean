import LeanVerify.Transitions
namespace LeanVerify
def new_horizons_kuiper_linkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= new_horizons_kuiper_linkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
