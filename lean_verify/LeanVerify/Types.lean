-- Grounded in hyperion-high-throughput (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hyperion_high_throughputUnitCostWei : Nat := 100000
def hyperion_high_throughputMaxCap : Nat := 10000
def hyperion_high_throughputDecimals : Nat := 18
inductive HyperionHighThroughputErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
