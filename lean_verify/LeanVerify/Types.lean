-- Grounded in nemesis-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nemesis_runUnitCostWei : Nat := 100000
def nemesis_runMaxCap : Nat := 10000
def nemesis_runDecimals : Nat := 18
inductive NemesisRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
