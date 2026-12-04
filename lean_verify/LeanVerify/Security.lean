import LeanVerify.Invariants
namespace LeanVerify
theorem radiant_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : radiantMint st amt val = none := by
  simp [radiantMint, hLock]

theorem radiant_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * radiantUnitCostWei) : radiantMint st amt val = none := by
  unfold radiantMint
  simp [Nat.not_le_of_lt hUnder]

theorem radiant_zero_owner_rejected (st : ContractState) :
    radiantAcceptOwner st 0 = none := by
  simp [radiantAcceptOwner]
end LeanVerify
