type Person = String
type Book = String
type Database = [(Person, Book)]

exampleBase = 
    [("Alice", "Postman Pat"),
     ("Anna", "All Alone"),
     ("Alice", "Spot"),
     ("Rory", "Postman Pat")]

returnLoan :: Database -> Person -> Book -> Database -- recursão
returnLoan [] _ _ = []
returnLoan ((p, b):xs) person book 
    | p == person && b == book = returnLoan xs person book
    | otherwise = (p, b) :  returnLoan xs person book

returnLoan2 :: Database -> Person -> Book -> Database -- funções de alta ordem
returnLoan2 db person book = filter(\(p, b) -> not (p == person && b == book)) db

returnLoan3 :: Database -> Person -> Book -> Database -- compreensão de listas
returnLoan3 db person book = [(p, b) | (p, b) <- db, not(p == person && b == book)]