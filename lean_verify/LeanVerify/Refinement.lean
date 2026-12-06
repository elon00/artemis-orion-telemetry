import LeanVerify.Correctness
namespace LeanVerify
def artemis_orion_telemetryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (artemis_orion_telemetryMint artemis_orion_telemetryInit 2 (2 * artemis_orion_telemetryUnitCostWei)).isSome = true := by decide
example : artemis_orion_telemetryMint { artemis_orion_telemetryInit with locked := 2 } 1 artemis_orion_telemetryUnitCostWei = none := by decide
example : artemis_orion_telemetryAcceptOwner artemis_orion_telemetryInit 0 = none := by decide
end LeanVerify
