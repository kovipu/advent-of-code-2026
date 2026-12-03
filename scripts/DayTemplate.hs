module Days.DayXX (runDay) where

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
inputParser = error "Not implemented yet!"

------------ TYPES ------------
type Input = Void

type OutputA = Void

type OutputB = Void

------------ PART A ------------
partA :: Input -> OutputA
partA = error "Not implemented yet!"

------------ PART B ------------
partB :: Input -> OutputB
partB = error "Not implemented yet!"
