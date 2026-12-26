fromList :: [t] -> List t
fromList [] = Nil
fromList (x:xs) = Cons x (fromList xs)