import LeanVerify.Invariants
namespace LeanVerify
theorem bch_cashtoken_launchpad_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_cashtoken_launchpad_aiMint st amt val = none := by
  simp [bch_cashtoken_launchpad_aiMint, hLock]

theorem bch_cashtoken_launchpad_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_cashtoken_launchpad_aiUnitCostWei) : bch_cashtoken_launchpad_aiMint st amt val = none := by
  unfold bch_cashtoken_launchpad_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_cashtoken_launchpad_ai_zero_owner_rejected (st : ContractState) :
    bch_cashtoken_launchpad_aiAcceptOwner st 0 = none := by
  simp [bch_cashtoken_launchpad_aiAcceptOwner]
end LeanVerify
