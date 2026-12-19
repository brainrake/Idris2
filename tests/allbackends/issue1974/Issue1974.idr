module Issue1974

%default total

data Tag : Type -> Type where
  BoolTag : Tag Bool
  OrderingTag : Tag Ordering

describe : {0 a : Type} -> a -> Tag a -> String
describe False BoolTag = "False"
describe LT OrderingTag = "LT"
describe _ _ = "other"

main : IO ()
main = putStrLn (describe LT OrderingTag)
