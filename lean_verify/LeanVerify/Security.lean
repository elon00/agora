import LeanVerify.Invariants
namespace LeanVerify
theorem agora_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : agoraMint st amt val = none := by
  simp [agoraMint, hLock]

theorem agora_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * agoraUnitCostWei) : agoraMint st amt val = none := by
  unfold agoraMint
  simp [Nat.not_le_of_lt hUnder]

theorem agora_zero_owner_rejected (st : ContractState) :
    agoraAcceptOwner st 0 = none := by
  simp [agoraAcceptOwner]
end LeanVerify
