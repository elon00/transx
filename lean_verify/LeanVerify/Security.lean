import LeanVerify.Invariants
namespace LeanVerify
theorem transx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : transxMint st amt val = none := by
  simp [transxMint, hLock]

theorem transx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * transxUnitCostWei) : transxMint st amt val = none := by
  unfold transxMint
  simp [Nat.not_le_of_lt hUnder]

theorem transx_zero_owner_rejected (st : ContractState) :
    transxAcceptOwner st 0 = none := by
  simp [transxAcceptOwner]
end LeanVerify
