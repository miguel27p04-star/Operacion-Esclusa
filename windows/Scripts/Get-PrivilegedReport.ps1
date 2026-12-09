Import-Module ActiveDirectory

$ErrorActionPreference = "Stop"
$fecha = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$reporte = "C:\Esclusa\Reportes\Privilegios_$fecha.txt"
$limite = (Get-Date).AddDays(-90)
$sid = (Get-ADDomain).DomainSID.Value

$grupos = @(
    "$sid-512"
    "$sid-518"
    "$sid-519"
    "S-1-5-32-544"
    "S-1-5-32-548"
    "S-1-5-32-549"
    "S-1-5-32-550"
    "S-1-5-32-551"
    "GG_AdminTI"
)

$resultado = & {
    "OPERACION ESCLUSA"
    "REPORTE DE AUDITORIA DE PRIVILEGIOS"
    "Fecha: $(Get-Date)"
    "Servidor: $env:COMPUTERNAME"
    "Dominio: $((Get-ADDomain).DNSRoot)"

    "`n===== GRUPOS PRIVILEGIADOS Y ADMINISTRATIVOS ====="

    foreach ($g in $grupos) {
        try {
            $grupo = Get-ADGroup -Identity $g
            "`nGrupo: $($grupo.Name)"

            $miembros = @(Get-ADGroupMember -Identity $grupo -Recursive)

            if ($miembros.Count -gt 0) {
                $miembros |
                    Select-Object Name, SamAccountName, ObjectClass |
                    Format-Table -AutoSize | Out-String
            } else {
                "Sin integrantes"
            }
        } catch {
            "No se pudo consultar el grupo: $g"
            $_.Exception.Message
        }
    }

    "`n===== CUENTAS INACTIVAS (90 DIAS) ====="

    $inactivos = @(Get-ADUser -Filter 'Enabled -eq $true' `
        -Properties LastLogonDate, WhenCreated |
        Where-Object {
            ($_.LastLogonDate -and $_.LastLogonDate -lt $limite) -or
            (-not $_.LastLogonDate -and $_.WhenCreated -lt $limite)
        })

    if ($inactivos.Count -gt 0) {
        $inactivos |
            Select-Object Name, Enabled, LastLogonDate, WhenCreated |
            Format-Table -AutoSize | Out-String
    } else {
        "No se encontraron cuentas inactivas de 90 dias."
    }

    "`n===== FIN DEL REPORTE ====="
}

$resultado | Out-File -FilePath $reporte -Encoding UTF8
$resultado
Write-Host "`nReporte guardado en: $reporte" -ForegroundColor Green