import LeanVerify.Invariants
namespace LeanVerify
theorem microx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : microxMint st amt val = none := by
  simp [microxMint, hLock]

theorem microx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * microxUnitCostWei) : microxMint st amt val = none := by
  unfold microxMint
  simp [Nat.not_le_of_lt hUnder]

theorem microx_zero_owner_rejected (st : ContractState) :
    microxAcceptOwner st 0 = none := by
  simp [microxAcceptOwner]
end LeanVerify
