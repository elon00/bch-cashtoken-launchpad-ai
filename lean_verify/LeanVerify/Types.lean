-- Grounded in bch-cashtoken-launchpad-ai (contracts/BCHPADProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_cashtoken_launchpad_aiUnitCostWei : Nat := 100000
def bch_cashtoken_launchpad_aiMaxCap : Nat := 10000
def bch_cashtoken_launchpad_aiDecimals : Nat := 9
inductive BchCashtokenLaunchpadAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
