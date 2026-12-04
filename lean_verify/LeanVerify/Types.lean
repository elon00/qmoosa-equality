-- Grounded in qmoosa-equality (backend/auth.py, backend/db.py, backend/grants.py, backend/main.py)
namespace LeanVerify
def qmoosa_equalityQuotaCap : Nat := 10000
def qmoosa_equalityEpochUnit : Nat := 100000
inductive QmoosaEqualityStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
