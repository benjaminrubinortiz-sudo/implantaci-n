# Creamos nombres.txt en la misma carpeta que este script
$archivo = Join-Path $PSScriptRoot 'nombres.txt'
$nombres = @("Ana", "Bruno", "Alicia", "Carlos", "Andrés")
Set-Content -Path $archivo -Value $nombres

# Leemos el archivo y mostramos sus líneas numeradas
$lineas = Get-Content -Path $archivo
$contador = 1
foreach ($nombre in $lineas) {
    Write-Output "$contador`: $nombre"
    $contador++
}

# Contamos las líneas y los nombres que empiezan por A
$empiezanPorA = @($lineas | Where-Object { $_ -like "A*" }).Count
Write-Output "El archivo tiene $($lineas.Count) líneas"
Write-Output "Nombres que empiezan por A: $empiezanPorA"
