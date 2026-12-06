import LeanVerify.Correctness
namespace LeanVerify
def zambia_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (zambia_sovereign_aiExecute zambia_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : zambia_sovereign_aiExecute zambia_sovereign_aiInitNode 101 5 false = none := by decide
example : zambia_sovereign_aiExecute { zambia_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
