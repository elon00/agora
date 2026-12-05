-- Grounded in agora (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def agoraUnitCostWei : Nat := 100000
def agoraMaxCap : Nat := 10000
def agoraDecimals : Nat := 18
inductive AgoraErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
