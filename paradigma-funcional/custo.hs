main :: IO ()
main = do

     putStrLn "Digite o custo de fábrica do carro: "
     custoFabricaStr <- getLine 

     let custoFabrica = read custoFabricaStr :: Double

     let percentagemDistribuidor = 0.12 * custoFabrica
     let impostos = 0.30 * custoFabrica
     let custoConsumidor = custoFabrica + percentagemDistribuidor + impostos 

     putStrLn ("O custo ao consumidor é: R$ " ++ show custoConsumidor)