#$puzzleInput = Get-Content $PSScriptRoot\example.txt
$puzzleInput = Get-Content $PSScriptRoot\input.txt

$product = 1
$puzzleInput | Group-Object | Sort-Object Count | Select-Object -First 3 | ForEach-Object { $product *= $_.Name }
$product