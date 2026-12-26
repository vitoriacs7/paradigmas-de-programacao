-- Tipo para árvores binárias
data Tree t = Empty | Node t (Tree t) (Tree t) 
deriving (Show)

colapse :: Tree t -> [t]
colapse Empty = []
colapse (Node x left right) = colapse left ++ [x] ++ colapse right 
 