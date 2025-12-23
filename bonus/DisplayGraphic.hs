{-
-- EPITECH PROJECT, 2025
-- wolfram
-- File description:
-- DisplayGraphic
-}

module DisplayGraphic (displayGraphic) where

import Opts (Conf(..), defaultConf, getOpts, baseLine, display, nextLine, Line(..), Cell(..))
import Graphics.Gloss hiding (Line)

cellSize :: Float
cellSize = 5

cellColor :: Cell -> Color
cellColor Alive = white
cellColor Dead  = black

drawCells :: [[Cell]] -> Picture
drawCells cells =
    let w = length (head cells)
        h = length cells
        offsetX = fromIntegral w * cellSize / 2
        offsetY = fromIntegral h * cellSize / 2
    in Pictures [translate (fromIntegral x * cellSize - offsetX) (fromIntegral (-y) * cellSize + offsetY)
        (color (cellColor cell) (rectangleSolid cellSize cellSize))
        | (y, row) <- zip [0..] cells
        , (x, cell) <- zip [0..] row ]

displayGraphic :: Conf -> Int -> Int -> Int -> IO ()
displayGraphic conf ruleNum w h =
    let generations = take h $ iterate (nextLine ruleNum) baseLine
        cells = map (\(Line lft rgt) -> reverse (take (w `div` 2) lft) ++ take (w `div` 2) rgt) generations
    in Graphics.Gloss.display (InWindow "Wolfram Automaton" (1280, 720) (100, 100))
        black
        (drawCells cells)

-- {-
-- -- Main Graphique
-- -}

-- import System.Environment (getArgs)
-- import System.Exit (exitWith, ExitCode(ExitFailure))
-- import Opts (Conf(..), defaultConf, getOpts, baseLine, display)
-- import DisplayGraphic (displayGraphic)

-- main :: IO ()
-- main = getArgs >>= \args ->
--     case getOpts defaultConf args of
--         Nothing -> putStrLn "Usage: ./wolfram --rule <n> [other options]"
--                    >> exitWith (ExitFailure 84)
--         Just conf ->
--             let ruleNumber = maybe (error "Rule is required") id (rule conf)
--                 linesCountVal = maybe 100 id (linesCount conf)  -- Valeur par défaut
--             in displayGraphic conf ruleNumber (window conf) linesCountVal