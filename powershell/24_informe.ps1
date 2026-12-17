param(
    [string]$Carpeta = $HOME,
    [int]$Cantidad = 10
)

# Comprobamos los parámetros
if ($Cantidad -lt 1) {
    throw 'La Cantidad debe ser como mínimo 1.'
}

# Creamos la carpeta de destino si no existe
if (-not (Test-Path -Path $Carpeta)) {
    New-Item -ItemType Directory -Path $Carpeta -Force | Out-Null
}

# Obtenemos todos los procesos y seleccionamos los que más CPU han usado
$procesos = @(Get-Process)
$seleccion = $procesos |
    Sort-Object -Property CPU -Descending |
    Select-Object -First $Cantidad -Property Name, Id, CPU, @{Name = 'MemoriaMB'; Expression = { [math]::Round($_.WorkingSet64 / 1MB, 1) }}

$fechaArchivo = Get-Date -Format 'yyyy-MM-dd'
$archivoCsv = Join-Path $Carpeta "procesos_$fechaArchivo.csv"
$archivoResumen = Join-Path $Carpeta "resumen_$fechaArchivo.txt"

# Guardamos los procesos en CSV
$seleccion | Export-Csv -Path $archivoCsv -NoTypeInformation -Encoding UTF8

# Creamos el resumen del sistema
$usuario = $env:USERNAME
if ([string]::IsNullOrWhiteSpace($usuario)) {
    $usuario = $env:USER
}

$resumen = @"
Equipo: $([Environment]::MachineName)
Usuario: $usuario
Fecha: $(Get-Date -Format 'dd/MM/yyyy HH:mm:ss')
Versión de PowerShell: $($PSVersionTable.PSVersion)
Número total de procesos: $($procesos.Count)
"@

$resumen | Out-File -FilePath $archivoResumen -Encoding utf8

Write-Output "Informe creado:"
Write-Output "  $archivoCsv"
Write-Output "  $archivoResumen"
