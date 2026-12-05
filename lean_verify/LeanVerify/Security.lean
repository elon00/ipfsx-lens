import LeanVerify.Invariants
namespace LeanVerify
theorem ipfsx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ipfsx_lensMint st amt val = none := by
  simp [ipfsx_lensMint, hLock]

theorem ipfsx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ipfsx_lensUnitCostWei) : ipfsx_lensMint st amt val = none := by
  unfold ipfsx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem ipfsx_lens_zero_owner_rejected (st : ContractState) :
    ipfsx_lensAcceptOwner st 0 = none := by
  simp [ipfsx_lensAcceptOwner]
end LeanVerify
