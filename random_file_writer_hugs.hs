module Main where

import System.IO
import Random

-- Função para gerar um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    gen <- getStdGen
    let (randomStr, _) = randomString gen 10
    return $ "random_file_" ++ randomStr ++ ".txt"

-- Função auxiliar para gerar string aleatória
randomString :: StdGen -> Int -> (String, StdGen)
randomString gen 0 = ("", gen)
randomString gen n = 
    let (char, gen') = randomR ('a', 'z') gen
        (rest, gen'') = randomString gen' (n-1)
    in (char : rest, gen'')

-- Função principal
main :: IO ()
main = do
    putStr "Digite algo para salvar no arquivo: "
    hFlush stdout
    userInput <- getLine
    
    fileName <- generateRandomFileName
    writeFile fileName userInput
    
    putStrLn $ "Conteúdo salvo no arquivo: " ++ fileName