import LeanVerify.Correctness
namespace LeanVerify
def vanuatu_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (vanuatu_sovereign_aiExecute vanuatu_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : vanuatu_sovereign_aiExecute vanuatu_sovereign_aiInitNode 101 5 false = none := by decide
example : vanuatu_sovereign_aiExecute { vanuatu_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
