-- Grounded in strix-spectral-tracer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def strix_spectral_tracerUnitCostWei : Nat := 100000
def strix_spectral_tracerMaxCap : Nat := 10000
def strix_spectral_tracerDecimals : Nat := 18
inductive StrixSpectralTracerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
