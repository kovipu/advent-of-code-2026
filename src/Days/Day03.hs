module Days.Day03 (runDay) where

{- ORMOLU_DISABLE -}
import Data.List
import Data.Map.Strict (Map)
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

import Util.Lib (enumerate)
import Util.Parsers (coordinateParser)
import Util.Util as U
{- ORMOLU_ENABLE -}

{- Helpers (see README):
  Util.Util as U: freq, chunksOf, chunksByPredicate, mapFromNestedLists, mapBoundingBox, (!!?), traceShowIdWithContext
  Util.Lib:       enumerate, getNeighbors, replace1D, replace2D
  Util.Parsers:   coordinateParser, around
  Util.Pair:      Pair (applicative pair), (<+>)
-}

runDay :: R.Day
runDay = R.runDay inputParser partA partB

------------ PARSER ------------
inputParser :: Parser Input
inputParser = coordinateParser Just 0

------------ TYPES ------------
type Input = Map (Int, Int) Char

------------ PART A ------------
partA :: Input -> Int
partA input = length $ foldl (\acc (x, y) -> addSquare trees acc (x, y)) Set.empty trees
  where
    addSquare trees acc (x, y) =
      foldl
        ( \acc' (x', y') ->
            let -- find other corners -> if they exist add the square to acc
                -- the same `elem` bullshit
                side = abs (x - x')
                cornerC = (x, y + side)
                cornerD = (x', y + side)
                square = Set.fromList [(x, y), (x', y'), cornerC, cornerD]
             in if all (\corner -> corner `elem` trees) square
                  then Set.insert square acc'
                  else acc'
        )
        acc
        sameY
      where
        sameY :: List (Int, Int)
        sameY =
          filter
            ( \(x', y') ->
                -- same Y different X
                y == y' && x /= x'
            )
            trees

    trees = Map.keys $ Map.filter (== '#') input

------------ PART B ------------
partB :: Input -> Int
partB = error "Not implemented yet!"
