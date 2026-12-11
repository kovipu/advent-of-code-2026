module Days.Day05 (runDay) where

{- ORMOLU_DISABLE -}
import Control.Applicative ((<|>))
import Data.List
import Data.List.Utils (replace)
import Data.Map.Strict (Map)
import           Data.Functor            (($>))
import qualified Data.Map.Strict as Map
import Data.Maybe
import Data.Set (Set)
import qualified Data.Set as Set
import Data.Vector (Vector)
import qualified Data.Vector as Vec
import qualified Util.Util as U

import qualified Program.RunDay as R (runDay, Day)
-- attoparsec's take/takeWhile clash with Prelude's; use P.take / P.takeWhile for the parser versions
import Data.Attoparsec.Text hiding (take, takeWhile)
import qualified Data.Attoparsec.Text as P
import Data.Void

import Util.Util (combinations)  
{- ORMOLU_ENABLE -}

{- Helpers (see README):
  Util.Util as U: freq, combinations, chunksOf, chunksByPredicate, mapFromNestedLists, mapBoundingBox, (!!?), traceShowIdWithContext
  Util.Lib:       enumerate, getNeighbors, replace1D, replace2D
  Util.Parsers:   coordinateParser, around
  Util.Pair:      Pair (applicative pair), (<+>)
-}

runDay :: R.Day
runDay = R.runDay inputParser partA partB

------------ PARSER ------------
inputParser :: Parser Input
inputParser = parseMicrowaveButton `sepBy` space

parseMicrowaveButton :: Parser MicrowaveButton
parseMicrowaveButton = do
  char '['
  op <- bksp <|> oct <|> repl <|> div <|> mul <|> val
  char ']'
  pure op
  where
    bksp = string "bksp" $> Bksp
    oct = string "oct" $> Oct
    repl = do
      a <- decimal
      string "->"
      Repl a <$> decimal
    div = do
      char '/'
      Div <$> decimal
    mul = do
      char '*'
      Mul <$> decimal
    val = Val <$> decimal

------------ TYPES ------------
type Input = [MicrowaveButton]

data MicrowaveButton = Val Int | Mul Int | Div Int | Repl Text Text | Oct | Bksp deriving (Show)

------------ PART A ------------
-- partA :: Input -> Int
partA buttons = combos
  where
    combos = [c | n <- [0 .. 3], c <- combinations n buttons]

-- calculate :: [MicrowaveButton] -> Int
-- calculate =
--   foldl
--     ( \acc btn -> case btn of
--         Val n -> acc * 10 + n
--         Mul n -> acc * n
--         Div n -> acc / n
--         Repl a b -> show a
--     )
--     0

------------ PART B ------------
partB :: Input -> Int
partB = error "Not implemented yet!"
