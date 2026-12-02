waypoints = "roygbv"

navigate i count [] = count
navigate i count (ch:instructions) = navigate new_index (count + movement) instructions 
  where
    m = ((length $ takeWhile (/= ch) waypoints) - i)
    movement = if m > 0 then m else (length waypoints) + m
    new_index = (i + movement) `mod` (length waypoints)

main = do
    input <- getContents
    let inputlines = lines input
    print $ map (navigate 0 0) inputlines
