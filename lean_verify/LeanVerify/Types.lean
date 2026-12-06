-- Grounded in solaris-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solaris_lensUnitCostWei : Nat := 100000
def solaris_lensMaxCap : Nat := 10000
def solaris_lensDecimals : Nat := 18
inductive SolarisLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
