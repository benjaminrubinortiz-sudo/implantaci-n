# Pedimos la edad y la convertimos a número entero
$edad = [int](Read-Host "¿Cuántos años tienes?")

if ($edad -lt 0) {
    Write-Output "Edad no válida"
}
elseif ($edad -lt 18) {
    Write-Output "Eres menor de edad"
}
elseif ($edad -ge 18 -and $edad -lt 65) {
    Write-Output "Eres mayor de edad"
}
else {
    Write-Output "Estás en edad de jubilación"
}
