-- Grounded in bridgx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bridgxUnitCostWei : Nat := 1
def bridgxMaxCap : Nat := 10000
def bridgxDecimals : Nat := 9
inductive BridgxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
