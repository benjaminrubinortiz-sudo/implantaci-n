# Cambia la puerta de enlace si tu router utiliza otra dirección
$puertaEnlace = '192.168.1.1'
$direcciones = @(
    '127.0.0.1',
    $puertaEnlace,
    '8.8.8.8',
    '192.168.1.250' # Dirección de ejemplo que normalmente no estará en la red
)

$respondidos = 0
Write-Output "Comprobando $($direcciones.Count) equipos..."

foreach ($direccion in $direcciones) {
    $responde = Test-Connection -ComputerName $direccion -Count 1 -Quiet -ErrorAction SilentlyContinue

    if ($responde) {
        Write-Host ("{0,-16} responde" -f $direccion) -ForegroundColor Green
        $respondidos++
    }
    else {
        Write-Host ("{0,-16} no responde" -f $direccion) -ForegroundColor Red
    }
}

Write-Output "Han respondido $respondidos de $($direcciones.Count) equipos"
