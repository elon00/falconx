import LeanVerify.Invariants
namespace LeanVerify
theorem falconx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : falconxMint st amt val = none := by
  simp [falconxMint, hLock]

theorem falconx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * falconxUnitCostWei) : falconxMint st amt val = none := by
  unfold falconxMint
  simp [Nat.not_le_of_lt hUnder]

theorem falconx_zero_owner_rejected (st : ContractState) :
    falconxAcceptOwner st 0 = none := by
  simp [falconxAcceptOwner]
end LeanVerify
