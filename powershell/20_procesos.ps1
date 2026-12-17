# Obtenemos los procesos ordenados por memoria RAM utilizada
$procesos = @(Get-Process)
$procesos | Sort-Object -Property WorkingSet64 -Descending |
    Select-Object -First 5 -Property Name, Id, @{Name = 'MemoriaMB'; Expression = { [math]::Round($_.WorkingSet64 / 1MB, 1) }} |
    Format-Table -AutoSize

Write-Output "Procesos en ejecución: $($procesos.Count)"
