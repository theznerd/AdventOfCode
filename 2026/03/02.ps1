#$puzzleInput = Get-Content $PSScriptRoot\example.txt
$puzzleInput = Get-Content $PSScriptRoot\input.txt

$trees = [Collections.Generic.List[object]]::new()
$treeList = @{}
$mapHeight = $puzzleInput.Count - 1 # zero index
$mapWidth = $puzzleInput[0].Length - 1 # zero index
for($y = 0; $y -le $mapHeight; $y++)
{
    for($x = 0; $x -le $mapWidth; $x++)
    {
        if($puzzleInput[$y][$x] -eq "#"){
            $trees.Add(@($x,$y))
            $treeList.Add("$x,$y","#")
        }
    }
}

# I wonder if there is a better way than brute force here...
$squareCount = 0
foreach($tree in $trees)
{
    # Tree is on bottom row or rightmost column
    if($tree[1] -eq $mapHeight -or $tree[0] -eq $mapWidth)
    {
        # Cannot be the top left corner of a square
        continue
    }

    # check other trees (to the right and level or down)
    $treesToRight = $trees.Where({$_[1] -ge $tree[1] -and $_[0] -gt $tree[0]})
    foreach($secondTree in $treesToRight)
    {
        $distanceX = $secondTree[0] - $tree[0]
        $distanceY = $secondTree[1] - $tree[1]
        $xy1 = "$($tree[0]-$distanceY)"+","+"$($tree[1]+$distanceX)"
        $xy2 = "$($secondTree[0]-$distanceY)"+","+"$($secondTree[1]+$distanceX)"
        if($treeList[$xy1] -and $treeList[$xy2])
        {
            $squareCount++
        }
    }
}
$squareCount