module Days.Day04 (runDay) where

{- ORMOLU_DISABLE -}
import Data.List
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

import Util.Lib (enumerate )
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
inputParser = many1 parseColor `sepBy` endOfLine

parseColor :: Parser (Maybe Color)
parseColor =
  choice
    [ char 'r' $> Just Red,
      char 'o' $> Just Orange,
      char 'y' $> Just Yellow,
      char 'g' $> Just Green,
      char 'b' $> Just Blue,
      char 'v' $> Just Violet,
      char '?' $> Nothing
    ]

------------ TYPES ------------
type Input = [[Maybe Color]]

data Color = Red | Orange | Yellow | Green | Blue | Violet deriving (Show, Eq)

------------ PART A ------------
partA :: Input -> Int
partA input = sum $ map shortestInstructions input

-- brute force by taking all 1, 2, 3... long starts of the string and
-- seeing if it repeated generates the word
shortestInstructions :: [Maybe Color] -> Int
shortestInstructions word = length $ fromJust $ find (ismatch word) allInsts
  where
    -- do the instructions match the word?
    ismatch word inst =
      all
        ( \(idx, barcode) ->
            case barcode of
              Just color -> color == inst !! (idx `mod` length inst)
              Nothing -> True
        )
        $ enumerate word

    -- list komprehensio joka on [1..] -> kaikki startit
    allInsts :: [[Color]]
    allInsts = concat [starts word n | n <- [1 .. length word]]

    -- palauta n pitkät startit
    starts :: [Maybe Color] -> Int -> [[Color]]
    starts word n =
      foldl
        ( \acc idx ->
            -- if idx has Nothing -> add all the colors to the end of all in acc
            case word !! idx of
              Just color -> map (\ls -> ls ++ [color]) acc
              Nothing -> concatMap (\ls -> map (\c -> ls ++ [c]) colors) acc
        )
        ( case head word of
            Just color -> [[color]]
            Nothing -> map (: []) colors
        )
        [1 .. n - 1]

    colors = [Red, Orange, Yellow, Green, Blue, Violet]

------------ PART B ------------
partB :: Input -> Int
partB input = shortestInstructions (concat input)
