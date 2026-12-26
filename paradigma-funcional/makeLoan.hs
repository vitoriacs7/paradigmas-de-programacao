type Person = String
type Book = String
type Database = [(Person, Book)]

exampleBase = 
    [("Alice", "Postman Pat"),
     ("Anna", "All Alone"),
     ("Alice", "Spot"),
     ("Rory", "Postman Pat")]

makeLoan :: Database -> Person -> Book -> Database
makeLoan db person book = (person, book) : db

