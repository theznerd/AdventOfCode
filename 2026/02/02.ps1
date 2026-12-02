#$puzzleInput = Get-Content $PSScriptRoot\example.txt
$puzzleInput = Get-Content $PSScriptRoot\input.txt

$distanceOrder = @{
    0 = @(0,5,4,3,2,1)
    1 = @(1,0,5,4,3,2)
    2 = @(2,1,0,5,4,3)
    3 = @(3,2,1,0,5,4)
    4 = @(4,3,2,1,0,5)
    5 = @(5,4,3,2,1,0)
}

$puzzleHash = @{}
$puzzleString = $puzzleInput.Replace("r",0).Replace("o",1).Replace("y",2).Replace("g",3).Replace("b",4).Replace("v",5)
$puzzleString.GetEnumerator() | ForEach-Object {
    $puzzleHash[[int]::Parse($_)] = ($puzzleHash[[int]::Parse($_)] ?? 0) + 1
}
$currentPos = 0
$distanceTraveled = 0
:traveling while($puzzleHash.Count -gt 0)
{
    $do = $distanceOrder[$currentPos]
    $k = 6
    for($i = 0; $i -lt 6 ; $i++)
    {
        if($puzzleHash[$do[$i]] -gt 0)
        {
            $currentPos = $do[$i]
            $puzzleHash[$do[$i]]--
            if($puzzleHash[$do[$i]] -eq 0){$puzzleHash.Remove($do[$i])}
            $distanceTraveled += $k
            continue traveling
        }
        $k--
    }
}
$distanceTraveled