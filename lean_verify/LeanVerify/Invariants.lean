import LeanVerify.Transitions
namespace LeanVerify
def artemis_orion_telemetrySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= artemis_orion_telemetryMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
