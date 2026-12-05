-- Grounded in ipfsx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ipfsx_lensUnitCostWei : Nat := 100000
def ipfsx_lensMaxCap : Nat := 10000
def ipfsx_lensDecimals : Nat := 18
inductive IpfsxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
