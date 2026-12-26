type Person = String
type Book = String
type Database = [(Person, Book)]

exampleBase = 
    [("Alice", "Postman Pat"),
     ("Anna", "All Alone"),
     ("Alice", "Spot"),
     ("Rory", "Postman Pat")]

books :: Database -> Person -> [Book] -- resursão
books [] _ = []
books ((p, b):xs) person 
    | p == person = b : books xs person
    | otherwise = books xs person

books2 :: Database -> Person -> [Book] -- funções de alta ordem 
books db person = map snd (filter (\(p, _) -> p == person) db)

books3 :: Database -> Person -> [Book] -- compreensão de listas
books3 db person = [b | (p, b) <- db, p == person]
