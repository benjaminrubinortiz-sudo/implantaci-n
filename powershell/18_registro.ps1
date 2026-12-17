# Elegimos la ruta según el sistema operativo
if ([System.IO.Path]::DirectorySeparatorChar -eq '\') {
    $carpeta = 'C:\PracticasPS'
}
else {
    $carpeta = Join-Path $HOME 'PracticasPS'
}

# Creamos la carpeta si todavía no existe
if (-not (Test-Path -Path $carpeta)) {
    New-Item -ItemType Directory -Path $carpeta | Out-Null
    Write-Output "Carpeta creada: $carpeta"
}
else {
    Write-Output "La carpeta ya existe"
}

# Obtenemos el nombre de usuario (funciona en Windows y Linux)
$usuario = $env:USERNAME
if ([string]::IsNullOrWhiteSpace($usuario)) {
    $usuario = $env:USER
}

$archivo = Join-Path $carpeta 'registro.txt'
$linea = "$(Get-Date -Format 'dd/MM/yyyy HH:mm:ss') - Usuario: $usuario"
Add-Content -Path $archivo -Value $linea
Write-Output "Línea añadida al registro"

Write-Output ""
Write-Output "--- Contenido de registro.txt ---"
Get-Content -Path $archivo
