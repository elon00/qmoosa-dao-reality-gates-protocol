import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dao_reality_gates_protocolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dao_reality_gates_protocolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
