-- Tipo para expressões (como exemplo)
data Expr = Val Int | Add Expr Expr | Mul Expr Expr 
deriving (Show)

showExpr :: Expr -> Int 
showExpr (Lit n) = show n
showExpr (Add e1 e2) = "(" ++ showExpr e1 + " + " showExpr e2 ++ ")"
showExpr (Mul e1 e2) = "(" ++ showExpr e1 ++ " * " showExpr e2 ++ ")"
