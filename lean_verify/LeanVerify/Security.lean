import LeanVerify.Invariants
namespace LeanVerify
theorem porpoise_rapid_ping_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : porpoise_rapid_pingMint st amt val = none := by
  simp [porpoise_rapid_pingMint, hLock]

theorem porpoise_rapid_ping_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * porpoise_rapid_pingUnitCostWei) : porpoise_rapid_pingMint st amt val = none := by
  unfold porpoise_rapid_pingMint
  simp [Nat.not_le_of_lt hUnder]

theorem porpoise_rapid_ping_zero_owner_rejected (st : ContractState) :
    porpoise_rapid_pingAcceptOwner st 0 = none := by
  simp [porpoise_rapid_pingAcceptOwner]
end LeanVerify
