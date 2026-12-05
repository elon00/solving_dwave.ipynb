-- Grounded in solving_dwave.ipynb (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def solving_dwave_ipynbUnitCostWei : Nat := 100000
def solving_dwave_ipynbMaxCap : Nat := 10000
def solving_dwave_ipynbDecimals : Nat := 18
inductive SolvingDwaveIpynbErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
