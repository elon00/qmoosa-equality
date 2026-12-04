import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_equalityInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (qmoosa_equalityExecute qmoosa_equalityInitNode 101 5 true).isSome = true := by decide
example : qmoosa_equalityExecute qmoosa_equalityInitNode 101 5 false = none := by decide
example : qmoosa_equalityExecute { qmoosa_equalityInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
