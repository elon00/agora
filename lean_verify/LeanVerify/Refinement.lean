import LeanVerify.Correctness
namespace LeanVerify
def agoraInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (agoraMint agoraInit 2 (2 * agoraUnitCostWei)).isSome = true := by decide
example : agoraMint { agoraInit with locked := 2 } 1 agoraUnitCostWei = none := by decide
example : agoraAcceptOwner agoraInit 0 = none := by decide
end LeanVerify
