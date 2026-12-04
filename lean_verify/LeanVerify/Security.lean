import LeanVerify.Invariants
namespace LeanVerify
theorem bridgx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bridgxMint st amt val = none := by
  simp [bridgxMint, hLock]

theorem bridgx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bridgxUnitCostWei) : bridgxMint st amt val = none := by
  unfold bridgxMint
  simp [Nat.not_le_of_lt hUnder]

theorem bridgx_zero_owner_rejected (st : ContractState) :
    bridgxAcceptOwner st 0 = none := by
  simp [bridgxAcceptOwner]
end LeanVerify
