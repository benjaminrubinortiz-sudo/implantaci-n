# Pedimos el número cuya tabla queremos mostrar
$numero = [int](Read-Host "¿Qué tabla quieres?")

for ($i = 1; $i -le 10; $i++) {
    Write-Output "$numero x $i = $($numero * $i)"
}
