# Función que calcula y devuelve el área de un rectángulo
function Get-AreaRectangulo {
    param(
        [double]$Base,
        [double]$Altura
    )

    return ($Base * $Altura)
}

# Función que calcula y devuelve el área de un círculo redondeada a 2 decimales
function Get-AreaCirculo {
    param(
        [double]$Radio
    )

    $area = [math]::PI * [math]::Pow($Radio, 2)
    return [math]::Round($area, 2)
}

# Pedimos los datos. Para decimales, escribe punto (por ejemplo, 2.5)
$baseRectangulo = [double](Read-Host "Base del rectángulo")
$alturaRectangulo = [double](Read-Host "Altura del rectángulo")
$areaRectangulo = Get-AreaRectangulo -Base $baseRectangulo -Altura $alturaRectangulo
Write-Output "Área del rectángulo: $areaRectangulo"

$radio = [double](Read-Host "Radio del círculo")
$areaCirculo = Get-AreaCirculo -Radio $radio
Write-Output "Área del círculo: $areaCirculo"
