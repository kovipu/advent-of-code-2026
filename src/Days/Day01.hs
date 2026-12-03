module Days.Day01 (runDay) where

{- ORMOLU_DISABLE -}
import Data.List
import Data.Map.Strict (Map)
import qualified Data.Map.Strict as Map
import Data.Maybe
import qualified Data.HashMap.Strict as HM
import Data.HashMap.Strict (HashMap)
import Data.Set (Set)
import qualified Data.Set as Set
import Data.Vector (Vector)
import qualified Data.Vector as Vec
import qualified Util.Util as U

import qualified Program.RunDay as R (runDay, Day)
import Data.Attoparsec.Text
import Data.Void
{- ORMOLU_ENABLE -}

runDay :: R.Day
runDay = R.runDay inputParser partA partB

------------ PARSER ------------
inputParser :: Parser Input
inputParser = decimal `sepBy` endOfLine

------------ TYPES ------------
type Input = [Int]

type OutputA = Int

type OutputB = Int

------------ PART A ------------
partA :: Input -> OutputA
partA = slop (flip compare)

------------ PART B ------------
partB :: Input -> OutputB
partB = slop compare

slop :: (Int -> Int -> Ordering) -> Input -> Int
slop f =
  foldl
    (\acc (a, _) -> acc * a)
    1
    . Data.List.take
      3
    . sortBy
      (\(_, a) (_, b) -> f a b)
    . HM.toList
    . foldl
      ( \acc a ->
          -- increment a or set to 1
          HM.insertWith (+) a 1 acc
      )
      HM.empty
