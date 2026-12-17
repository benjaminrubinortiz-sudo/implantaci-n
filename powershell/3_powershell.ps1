$nombre = Read-Host "¿Cómo te llamas?"
$ciudad = Read-Host "¿De qué ciudad eres?"

Write-Output ""
Write-Output "Hola, $nombre de $ciudad. ¡Bienvenido!"

Write-Output ""
Write-Output "Tu nombre tiene $($nombre.Length) letras."

Write-Output ""
Write-Output "En mayúsculas: $($nombre.ToUpper())