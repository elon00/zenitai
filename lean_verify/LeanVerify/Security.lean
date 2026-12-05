import LeanVerify.Invariants
namespace LeanVerify
theorem zenitai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zenitaiMint st amt val = none := by
  simp [zenitaiMint, hLock]

theorem zenitai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zenitaiUnitCostWei) : zenitaiMint st amt val = none := by
  unfold zenitaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem zenitai_zero_owner_rejected (st : ContractState) :
    zenitaiAcceptOwner st 0 = none := by
  simp [zenitaiAcceptOwner]
end LeanVerify
