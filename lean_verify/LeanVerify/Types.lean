-- Grounded in gramdao-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def gramdao_aiQuotaCap : Nat := 10000
def gramdao_aiEpochUnit : Nat := 100000
inductive GramdaoAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
