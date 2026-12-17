
$numero1 = [int](Read-Host "Primer número")
$numero2 = [int](Read-Host "Segundo número")


Write-Output ""
Write-Output "$numero1 + $numero2 = $($numero1 + $numero2)"
Write-Output "$numero1 - $numero2 = $($numero1 - $numero2)"
Write-Output "$numero1 * $numero2 = $($numero1 * $numero2)"


if ($numero2 -ne 0) {
    $division = [math]::Round(($numero1 / $numero2), 2)
    Write-Output "$numero1 / $numero2 = $division"

    Write-Output "Resto de $numero1 / $numero2 = $($numero1 % $numero2)"
}
else {
    Write-Output "No se puede dividir entre cero."
}