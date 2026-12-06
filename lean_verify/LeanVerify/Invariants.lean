import LeanVerify.Transitions
namespace LeanVerify
def somnia_synthetic_assets_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_synthetic_assets_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
