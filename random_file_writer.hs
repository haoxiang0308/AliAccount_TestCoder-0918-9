import System.IO
import System.Random
import Control.Monad

-- Função para gerar um nome de arquivo aleatório
generateRandomFileName :: IO String
generateRandomFileName = do
    randomStr <- replicateM 10 (randomRIO ('a', 'z'))
    return $ "random_file_" ++ randomStr ++ ".txt"

-- Função principal
main :: IO ()
main = do
    putStrLn "Digite algo para salvar no arquivo:"
    userInput <- getLine
    
    fileName <- generateRandomFileName
    writeFile fileName userInput
    
    putStrLn $ "Conteúdo salvo no arquivo: " ++ fileName