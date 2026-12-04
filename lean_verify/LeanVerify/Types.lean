-- Grounded in shadowx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shadowxUnitCostWei : Nat := 1
def shadowxMaxCap : Nat := 10000
def shadowxDecimals : Nat := 9
inductive ShadowxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
