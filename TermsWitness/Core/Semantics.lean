import Std
namespace TermsWitness
inductive Modality where
  | obligation | permission | prohibition | power
  deriving DecidableEq, Repr

inductive Truth where
  | yes | no | unknown
  deriving DecidableEq, Repr

structure DirectedClaim where
  holder : String
  debtor : String
  propositionId : String
  deriving Repr

end TermsWitness
