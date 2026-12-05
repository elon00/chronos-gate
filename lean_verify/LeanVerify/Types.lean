-- Grounded in chronos-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chronos_gateUnitCostWei : Nat := 100000
def chronos_gateMaxCap : Nat := 10000
def chronos_gateDecimals : Nat := 18
inductive ChronosGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
