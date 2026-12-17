# Generamos un número secreto entre 1 y 20 (ambos incluidos)
$secreto = Get-Random -Minimum 1 -Maximum 21
$intentos = 0
$numero = 0

Write-Output "He pensado un número del 1 al 20. ¡Adivínalo!"

do {
    $numero = [int](Read-Host "Tu intento")
    $intentos++

    if ($numero -lt $secreto) {
        Write-Output "Es mayor"
    }
    elseif ($numero -gt $secreto) {
        Write-Output "Es menor"
    }
} until ($numero -eq $secreto)

Write-Output "¡Correcto! Lo has adivinado en $intentos intentos."
