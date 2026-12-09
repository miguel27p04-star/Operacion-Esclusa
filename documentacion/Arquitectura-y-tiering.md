# Arquitectura y modelo por niveles

## Topología implementada

```mermaid
flowchart TB
    internet[Internet / actualizaciones] --- nat[VMnet8 NAT]
    nat --- dc[DC01 - AD DS y DNS]
    nat --- lnx[Ubuntu - srv-6459-LNX]
    dc --- lan[VMnet3 host-only 192.168.50.0/24]
    lnx --- lan
    lan --- host[Windows 11 físico - 192.168.50.1]
    lnx --- app[Docker reservas - puerto 8080]
```

DC01: 192.168.50.10; Ubuntu: 192.168.50.20. Las dos VMs comparten VMnet3. El host actúa como cliente de prueba. No hay evidencia de segmentos separados de administración y usuarios.

## Tiering propuesto (modelo lógico)

```mermaid
flowchart TB
    t0["Tier 0 - Identidad<br/>DC01, AD DS, DNS, GPO<br/>Administrador integrado"]
    t1["Tier 1 - Servidores y aplicaciones<br/>Ubuntu, SSH, Docker<br/>usradmin-lnx / servicio no root"]
    t2["Tier 2 - Trabajo cotidiano<br/>ricardo, auxiliar.contable, operador"]
    t0 -. separación de credenciales .- t1
    t1 -. mínimo privilegio .- t2
```

La cuenta `ricardo.admin` se mantiene separada de `ricardo`; su nivel exacto depende de la delegación efectiva y no se asigna automáticamente a Tier 0. Tier 0 administra la identidad, Tier 1 los servidores y Tier 2 el trabajo cotidiano. Las líneas punteadas expresan límites administrativos previstos, no rutas ni aislamiento implementado. No se afirma que la extensión de tiering esté implementada completamente.
