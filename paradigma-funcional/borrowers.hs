type Person = String
type Book = String
type Database = [(Person, Book)]

exampleBase = 
    [("Alice", "Postman Pat"),
     ("Anna", "All Alone"),
     ("Alice", "Spot"),
     ("Rory", "Postman Pat")]

    
borrowers :: Database -> Book -> [Person] -- resursão
borrowera [] _ = []
borrowers ((p, b); xs) book
     |b == book = p : borrowers xs book
     | otherwise = borrowers xs book

borrowers2 :: Database -> Book -> [Person] -- funções de alta ordem
borrowers2 db book = map fst (filter(\(_, b) -> b == book) db)

borrowers3 :: Database -> Book -> [Person] -- compreensão de listas
borrowers3 db book = [p | (p, b) <- db, b == book]

