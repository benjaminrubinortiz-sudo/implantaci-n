# Creamos un array con cinco productos
$productos = @("leche", "pan", "huevos", "arroz", "tomates")

Write-Output "Hay $($productos.Count) productos"
Write-Output "Primero: $($productos[0])"
Write-Output "Último: $($productos[-1])"
Write-Output ""

# Mostramos los productos numerados
$contador = 1
foreach ($producto in $productos) {
    Write-Output "$contador. $producto"
    $contador++
}

# Añadimos un producto nuevo al array
$nuevoProducto = Read-Host "Añade un producto"
$productos += $nuevoProducto
Write-Output "Ahora hay $($productos.Count) productos"
