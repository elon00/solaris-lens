import LeanVerify.Invariants
namespace LeanVerify
theorem solaris_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : solaris_lensMint st amt val = none := by
  simp [solaris_lensMint, hLock]

theorem solaris_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * solaris_lensUnitCostWei) : solaris_lensMint st amt val = none := by
  unfold solaris_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem solaris_lens_zero_owner_rejected (st : ContractState) :
    solaris_lensAcceptOwner st 0 = none := by
  simp [solaris_lensAcceptOwner]
end LeanVerify
