# Función que saluda según la hora indicada (0-23)
function Saludar {
    param(
        [string]$Nombre,
        [int]$Hora
    )

    if ($Hora -ge 6 -and $Hora -le 13) {
        $saludo = "Buenos días"
    }
    elseif ($Hora -ge 14 -and $Hora -le 20) {
        $saludo = "Buenas tardes"
    }
    else {
        $saludo = "Buenas noches"
    }

    Write-Output "$saludo, $Nombre"
}

# Tres llamadas con horas diferentes
Saludar -Nombre "Ana" -Hora 9
Saludar -Nombre "Luis" -Hora 16
Saludar -Nombre "Marta" -Hora 22

# Cuarta llamada con la hora actual del equipo
$horaActual = (Get-Date).Hour
Saludar -Nombre "Pablo" -Hora $horaActual
