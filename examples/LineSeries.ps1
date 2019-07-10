Set-StrictMode -Version Latest

$params = @{
    OutFile = "$PSScriptRoot\images\LineSeries.png"
    OutWidth = 800
    OutHeight = 800
}

function Get-RandomWalkSequence {
    param(
        [int]$Size
    )

    $r = New-Object Random 1234
    $v = 0
    for ($i = 0; $i -lt $Size; ++$i) {
        $v
        $v += $r.Next(3) - 1
    }
}

$size = 20
oxy.line -X (0..($size-1)) -Y (Get-RandomWalkSequence $size) -InterpolationAlgorithm spline | oxy.model -Title "Smoothed Line" @params
