import LeanVerify.Invariants
namespace LeanVerify
theorem hyperion_high_throughput_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hyperion_high_throughputMint st amt val = none := by
  simp [hyperion_high_throughputMint, hLock]

theorem hyperion_high_throughput_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hyperion_high_throughputUnitCostWei) : hyperion_high_throughputMint st amt val = none := by
  unfold hyperion_high_throughputMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperion_high_throughput_zero_owner_rejected (st : ContractState) :
    hyperion_high_throughputAcceptOwner st 0 = none := by
  simp [hyperion_high_throughputAcceptOwner]
end LeanVerify
