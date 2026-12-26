module MakeSpaces where
    
makeSpaces :: Int -> String
makeSpaces 0 = ""
makeSpaces n = " " ++ makeSpaces (n - 1)
