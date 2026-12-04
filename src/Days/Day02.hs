module Days.Day02 (runDay) where

{- ORMOLU_DISABLE -}
import Data.List
import Data.Hashable (Hashable)
import           Data.Functor            (($>))
import Data.Map.Strict (Map)
import qualified Data.HashMap.Strict as HM
import Data.HashMap.Strict (HashMap, (!))
import qualified Data.Map.Strict as Map
import Data.Maybe
import Data.Set (Set)
import qualified Data.Set as Set
import Data.Vector (Vector)
import qualified Data.Vector as Vec
import qualified Util.Util as U
import GHC.Generics (Generic)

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
inputParser = many1 parseColor

parseColor :: Parser Color
parseColor =
  choice
    [ char 'r' $> Red,
      char 'o' $> Orange,
      char 'y' $> Yellow,
      char 'g' $> Green,
      char 'b' $> Blue,
      char 'v' $> Violet
    ]

------------ TYPES ------------
type Input = [Color]

data Color = Red | Orange | Yellow | Green | Blue | Violet deriving (Show, Eq, Generic, Hashable)

type OutputA = Int

type OutputB = Int

------------ PART A ------------

partA :: Input -> OutputA
partA prog = snd $ foldl (\(pos, dist) inst -> (inst, dist + distanceBetween pos inst)) (Red, 0) prog

distanceBetween :: Color -> Color -> Int
distanceBetween a b = distancesMap ! a ! b

pattern :: [Color]
pattern = [Red, Orange, Yellow, Green, Blue, Violet]

distancesMap :: HashMap Color (HashMap Color Int)
distancesMap = HM.fromList $ map (\a -> (a, distances a)) pattern

distances :: Color -> HashMap Color Int
distances a = HM.fromList $ map (\b -> (b, distanceTo a b)) pattern
  where
    distanceTo a b =
      -- distance between a and the very next b
      (+ 1) $ fromJust $ elemIndex b $ drop 1 $ dropWhile (/= a) (pattern ++ pattern)

------------ PART B ------------
partB :: Input -> OutputB
partB prog = f Red 0 prog
  where
    f :: Color -> Int -> Input -> Int
    f _ acc [] = acc -- program empty -> return the total
    f pos acc prog = f next acc' rest
      where
        -- take the furthest away one -> will often be same color
        next = pickNext pos prog
        rest = delete next prog
        acc' = acc + distanceBetween pos next

        pickNext pos prog = fst $ maximumBy (\(_, a) (_, b) -> compare a b) (HM.toList options)
          where
            -- filter the options by what's still left in the prog
            -- take the longest one.
            options = HM.filterWithKey (\k _ -> k `elem` prog) (distancesMap ! pos)
