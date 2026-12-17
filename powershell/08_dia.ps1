# Pedimos un número del 1 al 7
$numero = [int](Read-Host "Número del día (1-7)")
$finDeSemana = $false
$valido = $true

switch ($numero) {
    1 { Write-Output "Lunes" }
    2 { Write-Output "Martes" }
    3 { Write-Output "Miércoles" }
    4 { Write-Output "Jueves" }
    5 { Write-Output "Viernes" }
    6 {
        Write-Output "Sábado"
        $finDeSemana = $true
    }
    7 {
        Write-Output "Domingo"
        $finDeSemana = $true
    }
    default {
        Write-Output "Número no válido"
        $valido = $false
    }
}

if ($valido -and $numero -ge 6) {
    Write-Output "¡Es fin de semana!"
}
