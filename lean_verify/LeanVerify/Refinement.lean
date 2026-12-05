import LeanVerify.Correctness
namespace LeanVerify
def bch_cashtoken_launchpad_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_cashtoken_launchpad_aiMint bch_cashtoken_launchpad_aiInit 2 (2 * bch_cashtoken_launchpad_aiUnitCostWei)).isSome = true := by decide
example : bch_cashtoken_launchpad_aiMint { bch_cashtoken_launchpad_aiInit with locked := 2 } 1 bch_cashtoken_launchpad_aiUnitCostWei = none := by decide
example : bch_cashtoken_launchpad_aiAcceptOwner bch_cashtoken_launchpad_aiInit 0 = none := by decide
end LeanVerify
