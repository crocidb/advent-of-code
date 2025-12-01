import Data.ByteString.Char8 (readInt)

runDialInstructionsMax :: Int -> Int -> [Int] -> [String] -> [Int]
runDialInstructionsMax st max values [] = values
runDialInstructionsMax st max values (inst : insts) = runDialInstructionsMax currValue max newValues insts
  where
    valueToSum = read (map (\c -> if c == 'L' then '-' else (if c == 'R' then ' ' else c)) inst) :: Int
    currValue = (st + valueToSum) `mod` max
    newValues = values ++ [currValue]

main = do
    input <- getContents
    let inputlines = lines input
    let totaldials = runDialInstructionsMax 50 100 [] inputlines
    print $ length $ filter (\x -> x == 0) totaldials
