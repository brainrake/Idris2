%logging "compiler.identity" 5

loop : Int -> IO ()
loop x = loop x

main : IO ()
main = loop 42
