module Issue2790

%default total

data Tag : Type -> Type where
  BoolTag : Tag Bool
  OrderingTag : Tag Ordering

describe : {0 a : Type} -> a -> Tag a -> String
describe False BoolTag = "False"
describe True BoolTag = "True"
describe LT OrderingTag = "LT"
describe EQ OrderingTag = "EQ"
describe _ _ = "other"

main : IO ()
main = do
  putStrLn (describe LT OrderingTag)
  putStrLn (describe EQ OrderingTag)
