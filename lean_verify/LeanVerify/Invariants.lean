import LeanVerify.Transitions
namespace LeanVerify
def bch_cashtoken_launchpad_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_cashtoken_launchpad_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
