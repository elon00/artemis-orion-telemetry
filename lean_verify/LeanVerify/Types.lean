-- Grounded in artemis-orion-telemetry (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def artemis_orion_telemetryUnitCostWei : Nat := 100000
def artemis_orion_telemetryMaxCap : Nat := 10000
def artemis_orion_telemetryDecimals : Nat := 18
inductive ArtemisOrionTelemetryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
