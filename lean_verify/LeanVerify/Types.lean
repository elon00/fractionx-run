-- Grounded in fractionx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fractionx_runUnitCostWei : Nat := 100000
def fractionx_runMaxCap : Nat := 10000
def fractionx_runDecimals : Nat := 18
inductive FractionxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
