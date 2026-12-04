-- Grounded in deviceslash (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def deviceslashUnitCostWei : Nat := 100000
def deviceslashMaxCap : Nat := 10000
def deviceslashDecimals : Nat := 18
inductive DeviceslashErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
