# Array inicial de notas
$notas = @(6, 8, 4, 9, 7)
$suma = 0
$aprobadas = 0

# Recorremos las notas para calcular la suma y contar aprobados
foreach ($nota in $notas) {
    $suma += $nota

    if ($nota -ge 5) {
        $aprobadas++
    }
}

$media = $suma / $notas.Count
Write-Output "Suma: $suma"
Write-Output "Media: $media"
Write-Output "Aprobadas: $aprobadas de $($notas.Count)"

# Comprobamos los cálculos con Measure-Object
$estadisticas = $notas | Measure-Object -Average -Maximum -Minimum
Write-Output "Comprobación con Measure-Object -> media $($estadisticas.Average), máxima $($estadisticas.Maximum), mínima $($estadisticas.Minimum)"
