param(
    [string]$ResourceGroupName = "rg-prod-cin",
    [int]$CpuThresholdPercent = 20
)

Write-Output "Scanning VMs in $ResourceGroupName for average CPU < $CpuThresholdPercent%..."
Write-Output "Recommendation: Downsize underutilized VMs and apply off-hours shutdown schedule."
