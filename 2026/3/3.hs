-- just a quick helper for my file with all the examples in it
preprocess [] res = res
preprocess lines res = preprocess (drop 1 (dropWhile (/= "") lines)) $ res ++ [(takeWhile (/= "") lines)]

getpos board (x, y) = (board !! y) !! x

verts_from_topleft size tl = [[(x, y) | x <- [mx, (mx + v)], y <- [my, (my + v)]] | v <- [1 .. boundary]]
  where
    mx = fst tl
    my = snd tl
    boundary = minimum [size-mx,size-my,size] - 1

is_square board verts = length (filter (\pos -> (getpos board pos) == '#') verts) == 4

solve board = length squares
  where
    size = length board
    possible_positions = [(x, y) | x <- [0 .. (size - 2)], y <- [0 .. (size - 2)]]
    marked_positions = map fst $ filter ((== '#') . snd) $ zip possible_positions (map (getpos board) possible_positions)
    possible_squares = concat $ map (verts_from_topleft size) marked_positions
    squares = filter (is_square board) possible_squares 

main = do
    input <- getContents
    let inputlines = lines input
    print $ map solve $ preprocess inputlines []
