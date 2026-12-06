import LeanVerify.Correctness
namespace LeanVerify
def porpoise_rapid_pingInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (porpoise_rapid_pingMint porpoise_rapid_pingInit 2 (2 * porpoise_rapid_pingUnitCostWei)).isSome = true := by decide
example : porpoise_rapid_pingMint { porpoise_rapid_pingInit with locked := 2 } 1 porpoise_rapid_pingUnitCostWei = none := by decide
example : porpoise_rapid_pingAcceptOwner porpoise_rapid_pingInit 0 = none := by decide
end LeanVerify
