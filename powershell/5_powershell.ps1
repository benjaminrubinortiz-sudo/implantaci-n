$numero = [int](Read-Host "Escribe un número")

if ($numero % 2 -eq 0) {
    Write-Output "El número $numero es PAR"
}
else {
    Write-Output "El número $numero es IMPAR"
}