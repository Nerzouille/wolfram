{-
-- EPITECH PROJECT, 2025
-- wolfram
-- File description:
-- Main
-}

module Opts (Conf(..), defaultConf, getOpts, baseLine, nextLine, Line(..), Cell(..), display) where

import Data.Bits (testBit)
import Text.Read (readMaybe)

data Conf = Conf
    { rule :: Maybe Int
    , start :: Int
    , linesCount :: Maybe Int
    , window :: Int
    , move :: Int
    , graphical :: Bool
    } deriving (Show)

defaultConf :: Conf
defaultConf = Conf
    { rule = Nothing
    , start = 0
    , linesCount = Nothing
    , window = 80
    , move = 0
    , graphical = False
    }

getOpts :: Conf -> [String] -> Maybe Conf
getOpts conf []
    | rule conf == Nothing = Nothing
    | otherwise = Just conf
getOpts _ [_] = Nothing
getOpts conf (flag:val:xs) = case flag of
    "--rule"   -> processRule conf val xs
    "--start"  -> readInt val >>= \s -> getOpts (conf { start = s }) xs
    "--lines"  -> readInt val >>= \l ->
                  getOpts (conf { linesCount = Just l }) xs
    "--window" -> readInt val >>= \w -> getOpts (conf { window = w }) xs
    "--move"   -> readInt val >>= \m -> getOpts (conf { move = m }) xs
    _          -> Nothing
    where
        readInt s = readMaybe s :: Maybe Int

getOpts conf (flag:xs) = case flag of
    "--graphic" -> getOpts (conf { graphical = True }) xs
    _           -> Nothing

processRule :: Conf -> String -> [String] -> Maybe Conf
processRule conf val xs = case readInt val of
    Just r | isValidRule r -> getOpts (conf { rule = Just r }) xs
    _ -> Nothing
    where
        readInt s = readMaybe s :: Maybe Int
        isValidRule r = r >= 0 && r <= 255

data Cell = Alive | Dead deriving (Eq)

instance Show Cell where
    show Alive = "*"
    show Dead  = " "

cellToBit :: Cell -> Int
cellToBit Alive = 1
cellToBit Dead  = 0

data Line = Line [Cell] [Cell]

instance Show Line where
    show = showLine defaultConf

showLine :: Conf -> Line -> String
showLine conf (Line lft rgt) =
    let winWidth = window conf
        shift = move conf
        leftShift | shift > 0  = winWidth `div` 2 + shift
                  | otherwise  = winWidth `div` 2 - abs shift
        rightShift | shift > 0 = winWidth `div` 2 - shift
                   | otherwise = winWidth `div` 2 + abs shift
        displayedCells = reverse (take leftShift lft) ++ take rightShift rgt
    in concatMap show displayedCells

baseLine :: Line
baseLine = Line (repeat Dead) (Alive : repeat Dead)

applyRule :: Int -> (Cell, Cell, Cell) -> Cell
applyRule ruleNum (l, c, r) =
    let index = 4 * cellToBit l + 2 * cellToBit c + cellToBit r
    in if testBit ruleNum index then Alive else Dead

generateR :: Int -> [Cell] -> [Cell]
generateR ruleNum (l : c : r : xs) =
    applyRule ruleNum (l, c, r) : generateR ruleNum (c : r : xs)
generateR _ _ = []

generateL :: Int -> [Cell] -> [Cell]
generateL ruleNum (r : c : l : xs) =
    applyRule ruleNum (l, c, r) : generateL ruleNum (c : l : xs)
generateL _ _ = []

nextLine :: Int -> Line -> Line
nextLine _ (Line [] []) = Line [] []
nextLine _ (Line [] _) = Line [] []
nextLine _ (Line _ []) = Line [] []
nextLine ruleNum (Line lft rgt) =
    let (l:ls) = lft
        (r:rs) = rgt
        newLft = generateL ruleNum (r:l:ls)
        newRgt = generateR ruleNum (l:r:rs)
    in Line newLft newRgt

display :: Conf -> Int -> Maybe Int -> Int -> Line -> IO ()
display _ _ (Just 0) _ _ = return ()
display conf startn (Just n) ruleNum l
    | startn > 0 =
        display conf (startn - 1) (Just n) ruleNum (nextLine ruleNum l)
    | otherwise = printAndLoop conf startn (Just n) ruleNum l
display conf startn Nothing ruleNum l
    | startn > 0 =
        display conf (startn - 1) Nothing ruleNum (nextLine ruleNum l)
    | otherwise = printAndLoop conf startn Nothing ruleNum l

printAndLoop :: Conf -> Int -> Maybe Int -> Int -> Line -> IO ()
printAndLoop conf startn n ruleNum l =
    putStrLn (showLine conf l) >>
    case n of
        Just n' ->
            display conf startn (Just (n' - 1)) ruleNum (nextLine ruleNum l)
        Nothing -> display conf startn Nothing ruleNum (nextLine ruleNum l)