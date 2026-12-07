-- Grounded in zambia-sovereign-ai (scripts/rea_inspector.py, scripts/rsi_engine.py, src/conway_consensus.py, src/pqc_layer.py)
namespace LeanVerify
def zambia_sovereign_aiQuotaCap : Nat := 10000
def zambia_sovereign_aiEpochUnit : Nat := 100000
inductive ZambiaSovereignAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
