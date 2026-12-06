import LeanVerify.Invariants
namespace LeanVerify
theorem artemis_orion_telemetry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : artemis_orion_telemetryMint st amt val = none := by
  simp [artemis_orion_telemetryMint, hLock]

theorem artemis_orion_telemetry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * artemis_orion_telemetryUnitCostWei) : artemis_orion_telemetryMint st amt val = none := by
  unfold artemis_orion_telemetryMint
  simp [Nat.not_le_of_lt hUnder]

theorem artemis_orion_telemetry_zero_owner_rejected (st : ContractState) :
    artemis_orion_telemetryAcceptOwner st 0 = none := by
  simp [artemis_orion_telemetryAcceptOwner]
end LeanVerify
