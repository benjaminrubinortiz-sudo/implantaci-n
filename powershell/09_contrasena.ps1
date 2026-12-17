# Pedimos la contraseña
$contrasena = Read-Host "Escribe una contraseña"
$valida = $true

# Comprobamos la longitud
if ($contrasena.Length -lt 8) {
    Write-Output "- Le faltan al menos 8 caracteres"
    $valida = $false
}

# Comprobamos que contenga al menos un número
if ($contrasena -notmatch "\d") {
    Write-Output "- Le falta al menos un número"
    $valida = $false
}

# -cmatch distingue entre mayúsculas y minúsculas
if ($contrasena -cnotmatch "[A-Z]") {
    Write-Output "- Le falta al menos una letra mayúscula"
    $valida = $false
}

if ($valida) {
    Write-Host "Contraseña válida" -ForegroundColor Green
}
else {
    Write-Output "Contraseña NO válida"
}
