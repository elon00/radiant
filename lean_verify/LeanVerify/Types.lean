-- Grounded in radiant (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def radiantUnitCostWei : Nat := 1
def radiantMaxCap : Nat := 10000
def radiantDecimals : Nat := 9
inductive RadiantErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
