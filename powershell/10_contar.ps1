# Mostramos los números del 1 al 10, uno por línea
for ($i = 1; $i -le 10; $i++) {
    Write-Output $i
}

# Mostramos los números pares del 2 al 20 en una línea
Write-Host "Pares: " -NoNewline
for ($i = 2; $i -le 20; $i += 2) {
    Write-Host "$i " -NoNewline
}
Write-Host
