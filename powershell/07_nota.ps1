# Pedimos la nota y la convertimos a entero
$nota = [int](Read-Host "Introduce la nota (0-10)")

if ($nota -lt 0 -or $nota -gt 10) {
    Write-Host "Nota no válida" -ForegroundColor Red
}
elseif ($nota -lt 5) {
    Write-Output "Calificación: Suspenso"
}
elseif ($nota -le 6) {
    Write-Output "Calificación: Aprobado"
}
elseif ($nota -le 8) {
    Write-Output "Calificación: Notable"
}
else {
    Write-Output "Calificación: Sobresaliente"
}
