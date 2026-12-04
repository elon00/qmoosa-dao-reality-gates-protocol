import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dao_reality_gates_protocol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dao_reality_gates_protocolMint st amt val = none := by
  simp [qmoosa_dao_reality_gates_protocolMint, hLock]

theorem qmoosa_dao_reality_gates_protocol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dao_reality_gates_protocolUnitCostWei) : qmoosa_dao_reality_gates_protocolMint st amt val = none := by
  unfold qmoosa_dao_reality_gates_protocolMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dao_reality_gates_protocol_zero_owner_rejected (st : ContractState) :
    qmoosa_dao_reality_gates_protocolAcceptOwner st 0 = none := by
  simp [qmoosa_dao_reality_gates_protocolAcceptOwner]
end LeanVerify
