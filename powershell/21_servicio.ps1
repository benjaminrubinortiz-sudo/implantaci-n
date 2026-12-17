# Este ejercicio está pensado para Windows
$nombre = Read-Host "Nombre del servicio"
$servicio = Get-Service -Name $nombre -ErrorAction SilentlyContinue

if ($null -eq $servicio) {
    Write-Output "El servicio no existe"
}
else {
    Write-Output "Servicio: $($servicio.DisplayName)"

    if ($servicio.Status -eq 'Running') {
        Write-Host "Estado: EN MARCHA" -ForegroundColor Green
    }
    else {
        Write-Host "Estado: PARADO" -ForegroundColor Red
    }
}

# Contamos los servicios en marcha y parados
$servicios = @(Get-Service)
$enMarcha = @($servicios | Where-Object { $_.Status -eq 'Running' }).Count
$parados = @($servicios | Where-Object { $_.Status -eq 'Stopped' }).Count

Write-Output "Servicios en marcha: $enMarcha"
Write-Output "Servicios parados: $parados"
