module Main where

import System.Process (system)
import Control.Concurrent (threadDelay)
import System.IO (hFlush, stdout)
import Data.Time (getCurrentTime, formatTime, defaultTimeLocale)
import Control.Monad (forever)
import System.Exit (ExitCode(ExitSuccess, ExitFailure))

main :: IO ()

main = forever $ do 
    now <- getCurrentTime
    let timestamp = formatTime defaultTimeLocale "[%Y-%m-%d %H:%M:%S] " now

    putStr $ timestamp ++ "Run queuedwebhook..."

    hFlush stdout 

    exitCode <- system "sudo -u www-data php /var/www/glpi/front/cron.php --force queuedwebhook 2>&1"

    case exitCode of
        ExitSuccess   -> putStrLn "Succesfull"
        ExitFailure _ -> putStrLn "Error"

    threadDelay (60*1000000)    