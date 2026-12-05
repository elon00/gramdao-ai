import LeanVerify.Correctness
namespace LeanVerify
def gramdao_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (gramdao_aiExecute gramdao_aiInitNode 101 5 true).isSome = true := by decide
example : gramdao_aiExecute gramdao_aiInitNode 101 5 false = none := by decide
example : gramdao_aiExecute { gramdao_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
