import LeanVerify.Invariants
namespace LeanVerify
theorem deviceslash_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : deviceslashMint st amt val = none := by
  simp [deviceslashMint, hLock]

theorem deviceslash_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * deviceslashUnitCostWei) : deviceslashMint st amt val = none := by
  unfold deviceslashMint
  simp [Nat.not_le_of_lt hUnder]

theorem deviceslash_zero_owner_rejected (st : ContractState) :
    deviceslashAcceptOwner st 0 = none := by
  simp [deviceslashAcceptOwner]
end LeanVerify
