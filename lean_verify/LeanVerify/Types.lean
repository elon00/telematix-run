-- Grounded in telematix-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def telematix_runUnitCostWei : Nat := 100000
def telematix_runMaxCap : Nat := 10000
def telematix_runDecimals : Nat := 18
inductive TelematixRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
