-- Tipo para árvores binárias
data Tree t = Empty | Node t (Tree t) (Tree t) 
deriving (Show)

mapTree :: (t -> u) -> Tree t -> Tree u
mapTree _ Empty = Empty
mapTree f (Node x left right) = Node (f x) (mapTree f left) (mapTree f right)



