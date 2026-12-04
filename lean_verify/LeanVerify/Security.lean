import LeanVerify.Invariants
namespace LeanVerify
theorem lensx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lensxMint st amt val = none := by
  simp [lensxMint, hLock]

theorem lensx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lensxUnitCostWei) : lensxMint st amt val = none := by
  unfold lensxMint
  simp [Nat.not_le_of_lt hUnder]

theorem lensx_zero_owner_rejected (st : ContractState) :
    lensxAcceptOwner st 0 = none := by
  simp [lensxAcceptOwner]
end LeanVerify
