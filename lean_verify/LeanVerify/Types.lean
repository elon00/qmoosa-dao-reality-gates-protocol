-- Grounded in qmoosa-dao-reality-gates-protocol (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dao_reality_gates_protocolUnitCostWei : Nat := 100000
def qmoosa_dao_reality_gates_protocolMaxCap : Nat := 10000
def qmoosa_dao_reality_gates_protocolDecimals : Nat := 18
inductive QmoosaDaoRealityGatesProtocolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
