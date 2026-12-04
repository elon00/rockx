import LeanVerify.Invariants
namespace LeanVerify
theorem rockx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rockxMint st amt val = none := by
  simp [rockxMint, hLock]

theorem rockx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rockxUnitCostWei) : rockxMint st amt val = none := by
  unfold rockxMint
  simp [Nat.not_le_of_lt hUnder]

theorem rockx_zero_owner_rejected (st : ContractState) :
    rockxAcceptOwner st 0 = none := by
  simp [rockxAcceptOwner]
end LeanVerify
