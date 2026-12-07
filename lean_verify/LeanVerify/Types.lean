-- Grounded in new-horizons-kuiper-link (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def new_horizons_kuiper_linkUnitCostWei : Nat := 100000
def new_horizons_kuiper_linkMaxCap : Nat := 10000
def new_horizons_kuiper_linkDecimals : Nat := 18
inductive NewHorizonsKuiperLinkErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
