# Repetimos el cálculo hasta que el usuario escriba 'salir'
$salir = $false

 do {
    $textoDividendo = Read-Host "Dividendo (o 'salir')"

    if ($textoDividendo.Trim().ToLowerInvariant() -eq 'salir') {
        Write-Output "Adiós"
        $salir = $true
    }
    else {
        try {
            # InvariantCulture permite introducir decimales con punto
            $dividendo = [double]::Parse($textoDividendo, [Globalization.CultureInfo]::InvariantCulture)
            $textoDivisor = Read-Host "Divisor"
            $divisor = [double]::Parse($textoDivisor, [Globalization.CultureInfo]::InvariantCulture)

            if ($divisor -eq 0) {
                throw [System.DivideByZeroException]::new()
            }

            $resultado = $dividendo / $divisor
            Write-Output "Resultado: $resultado"
        }
        catch [System.DivideByZeroException] {
            Write-Host "Error: no se puede dividir entre cero."
        }
        catch [System.FormatException] {
            Write-Host "Error: lo que has escrito no es un número."
        }
        catch {
            Write-Host "Error: $($_.Exception.Message)"
        }
        finally {
            Write-Output "Fin del cálculo"
        }
    }
} until ($salir)
