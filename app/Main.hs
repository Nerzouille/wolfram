{-
-- EPITECH PROJECT, 2025
-- wolfram
-- File description:
-- Main
-}

import System.Environment (getArgs)
import System.Exit (exitWith, ExitCode(ExitFailure))
import Opts (Conf(..), defaultConf, getOpts, baseLine, display)
import DisplayGraphic (displayGraphic)

main :: IO ()
main = getArgs >>= \args ->
    case getOpts defaultConf args of
        Nothing -> putStrLn "Usage: ./wolfram --rule <n> [other options]"
                   >> exitWith (ExitFailure 84)
        Just conf ->
            let ruleNumber = maybe (error "Rule is required") id (rule conf)
                linesCountVal = linesCount conf
            in if graphical conf
                then displayGraphic conf ruleNumber (window conf) (maybe 100 id linesCountVal)
                else display conf (start conf) linesCountVal ruleNumber baseLine
