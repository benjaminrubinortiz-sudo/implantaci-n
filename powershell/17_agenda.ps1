# Creamos una hashtable con cuatro contactos
$agenda = @{
    "Ana" = "611223344"
    "Jorge" = "644556677"
    "Lucía" = "622334455"
    "Marcos" = "633445566"
}

Write-Output "--- AGENDA ---"
foreach ($nombre in $agenda.Keys) {
    Write-Output "$nombre`: $($agenda[$nombre])"
}

# Buscamos un contacto
$buscado = Read-Host "Buscar contacto"

if ($agenda.ContainsKey($buscado)) {
    Write-Output "$buscado`: $($agenda[$buscado])"
}
else {
    Write-Output "$buscado no está en la agenda."
    $telefono = Read-Host "Teléfono de $buscado"
    $agenda[$buscado] = $telefono
    Write-Output "Contacto añadido. La agenda tiene $($agenda.Count) contactos."
}
