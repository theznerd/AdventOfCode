#$puzzleInput = Get-Content $PSScriptRoot\example.txt
$puzzleInput = Get-Content $PSScriptRoot\input.txt

$puzzleInput = "0" + $puzzleInput.Replace("r",0).Replace("o",1).Replace("y",2).Replace("g",3).Replace("b",4).Replace("v",5)
$puzzleInput = $puzzleInput.GetEnumerator() | ForEach-Object {[int]::Parse($_)}
$distanceTraveled = 0
for($i = 0; $i -lt $puzzleInput.Length - 1; $i++)
{
    $distanceTraveled += $puzzleInput[($i+1)] - $puzzleInput[$i]
    if($puzzleInput[($i+1)] -le $puzzleInput[$i]) { $distanceTraveled += 6}
}
$distanceTraveled