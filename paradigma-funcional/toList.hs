-- Tipo para listas personalizadas
data List t = Nil | Cons t (List t) deriving (Show)

toList :: List t -> [t]
toList Nil = []
toList (Cons x xs) = x : toList xs
