-- Grounded in porpoise-rapid-ping (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def porpoise_rapid_pingUnitCostWei : Nat := 100000
def porpoise_rapid_pingMaxCap : Nat := 10000
def porpoise_rapid_pingDecimals : Nat := 18
inductive PorpoiseRapidPingErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
