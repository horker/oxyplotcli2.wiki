Set-StrictMode -Version Latest

$modulePath = Split-Path -Parent (Get-Module oxyplotcli).Path

$params = @{
    OutFile = "$PSScriptRoot\images\CandleStickAndVolumeSeries.png"
    OutWidth = 800
    OutHeight = 800
}

$orcl = Import-Csv $modulePath\datasets\stock\ORCL.csv |
    oxy.candlev -XName Date -OpenName Open -HighName High -LowName Low -CloseName Close -BuyVolumeName Volume -Title ORCL

$dji = Import-Csv $modulePath\datasets\stock\^DJI.csv |
    oxy.candlev -XName Date -OpenName Open -HighName High -LowName Low -CloseName Close -BuyVolumeName Volume -Title "Dow Jones"

$axis = oxy.axis.dateTime -StringFormat "yyyy/MMM" -IntervalType Months

oxy.model -SeriesInfo $orcl, $dji -Axis $axis -Title "Historical Stock Price" @params
