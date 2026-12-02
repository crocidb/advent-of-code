import Data.List (sortOn)

waypoints = "roygbv"

navigate i count [] = count
navigate i count (ch:instructions) = navigate new_index (count + movement) instructions 
  where
    m = ((length $ takeWhile (/= ch) waypoints) - i)
    movement = if m > 0 then m else (length waypoints) + m
    new_index = (i + movement) `mod` (length waypoints)

rotate (x : xs) = xs ++ [x]
sort str = map fst $ reverse $ sortOn snd $ zip str $ map (\x -> 1 + (length $ takeWhile (/= x) (rotate waypoints))) str

main = do
    input <- getContents
    let inputlines = lines input
    print $ map ((navigate 0 0) . sort) inputlines
