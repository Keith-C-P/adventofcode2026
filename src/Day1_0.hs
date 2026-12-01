module Day1_0 (printFile) where

import System.IO
import Data.Map (Map)
import GHC.IO (FilePath)

printFile :: FilePath -> IO ()
printFile path = do
  contents <- readFile path
  mapM_ putStrLn (lines contents)

readNumbers :: FilePath -> [Int]
readNumbers = do
  contents <- readFile path
  map (readMaybe :: String -> IntMaybe)
