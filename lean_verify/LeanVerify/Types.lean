-- Grounded in veris-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veris_runUnitCostWei : Nat := 100000
def veris_runMaxCap : Nat := 10000
def veris_runDecimals : Nat := 18
inductive VerisRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
