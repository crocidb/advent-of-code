import Data.List (nub, sortOn)

main = do
    input <- getContents
    let inputlines = map (\x -> read x :: Int) $ lines input
    let count = nub $ zip inputlines $ map length $ map (\x -> filter (\y -> y == x) inputlines) inputlines
    let top3 = take 3 $ reverse $ sortOn (\(v, n) -> n) $ count
    print $ product $ map fst top3
