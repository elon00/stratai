import LeanVerify.Invariants
namespace LeanVerify
theorem stratai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : strataiMint st amt val = none := by
  simp [strataiMint, hLock]

theorem stratai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * strataiUnitCostWei) : strataiMint st amt val = none := by
  unfold strataiMint
  simp [Nat.not_le_of_lt hUnder]

theorem stratai_zero_owner_rejected (st : ContractState) :
    strataiAcceptOwner st 0 = none := by
  simp [strataiAcceptOwner]
end LeanVerify
