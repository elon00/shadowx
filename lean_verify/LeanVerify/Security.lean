import LeanVerify.Invariants
namespace LeanVerify
theorem shadowx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shadowxMint st amt val = none := by
  simp [shadowxMint, hLock]

theorem shadowx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shadowxUnitCostWei) : shadowxMint st amt val = none := by
  unfold shadowxMint
  simp [Nat.not_le_of_lt hUnder]

theorem shadowx_zero_owner_rejected (st : ContractState) :
    shadowxAcceptOwner st 0 = none := by
  simp [shadowxAcceptOwner]
end LeanVerify
