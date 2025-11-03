module Main where

import System.Random (randomRIO)
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSave :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSave func xs = do
    let result = map func xs
    randomName <- generateRandomName
    writeFile (randomName ++ ".txt") (unlines $ map show result)
    putStrLn $ "Resultado guardado en " ++ randomName ++ ".txt"

-- Genera un nombre de archivo aleatorio
generateRandomName :: IO String
generateRandomName = do
    randomPart <- randomRIO (1000 :: Int, 9999)
    return $ "output_" ++ show randomPart

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    applyAndSave (^2) numbers  -- Aplica la función de elevar al cuadrado a la lista de números