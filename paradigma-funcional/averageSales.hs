sales :: Int -> Int
sales 0 = 10
sales 1 = 20
sales 2 = 30
sales 3 = 40
sales 4 = 50
sales 5 = 60
sales n = 0

totalSales :: Int -> Int
totalSales 0 = sales 0
totalSales n = sales n + totalSales (n - 1)

averageSales :: Int -> Float
averageSales n = fromIntegral (totalSales n) / fromIntegral (n + 1)