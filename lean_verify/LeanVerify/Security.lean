import LeanVerify.Invariants
namespace LeanVerify
theorem hybridx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hybridxMint st amt val = none := by
  simp [hybridxMint, hLock]

theorem hybridx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hybridxUnitCostWei) : hybridxMint st amt val = none := by
  unfold hybridxMint
  simp [Nat.not_le_of_lt hUnder]

theorem hybridx_zero_owner_rejected (st : ContractState) :
    hybridxAcceptOwner st 0 = none := by
  simp [hybridxAcceptOwner]
end LeanVerify
