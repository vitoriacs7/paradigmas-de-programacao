-- Tipo para árvores binárias
data Tree t = Empty | Node t (Tree t) (Tree t) 
deriving (Show)

depth :: Tree t -> Int 
depth Empty = 0 
depth (Node _ left right) = 1 + max (depth left) (depth right)
