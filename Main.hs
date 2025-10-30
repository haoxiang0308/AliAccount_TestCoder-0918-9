module Main where

import System.Random
import Data.List (intercalate)

-- Función de orden superior que aplica una función a una lista y guarda el resultado en un archivo con nombre aleatorio
applyAndSaveRandom :: (Show a, Show b) => (a -> b) -> [a] -> IO ()
applyAndSaveRandom func xs = do
    let result = map func xs
    randomName <- generateRandomName
    writeFile (randomName ++ ".txt") (intercalate "\n" (map show result))
    putStrLn $ "Resultado guardado en: " ++ randomName ++ ".txt"

-- Genera un nombre aleatorio de 10 caracteres
generateRandomName :: IO String
generateRandomName = do
    gen <- getStdGen
    let (randoms, newGen) = splitRandoms gen
    let name = take 10 $ randomRs ('a', 'z') newGen
    setStdGen newGen
    return name
  where
    splitRandoms g = let (a, b) = split g in (randomRs (0, 9) a, b)

-- Ejemplo de uso
main :: IO ()
main = do
    let numbers = [1, 2, 3, 4, 5]
    let square x = x * x
    applyAndSaveRandom square numbers