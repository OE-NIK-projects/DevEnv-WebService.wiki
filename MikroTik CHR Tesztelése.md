## Előkövetelmények

- Sikeresen feltelepített projekt
- Linux környezet és a következő parancsok:
  - `pwsh`
  - `id`
  - `wg-quick`
  - `ssh`
  - `dhcping`
  - `sudo` (ha nem a **root** felhasználó futtatja a szkriptet)

> [!CAUTION]
> Windows rendszereken a WSL 2 használata nem ajánlott, mert a Hyper-V használata miatt a gazda rendszer is virtualizálva fut és ez komolyan befolyásolhatja VMWare alatt futó virtuális gépek teljesítményét!

## Folyamat

1. Futtassa le a [scripts/tests/mikrotik.ps1](../blob/main/scripts/tests/mikrotik.ps1) szkriptet.
2. Ha szükséges, adja meg a `sudo` számára a szükséges jelszót.
3. Ha az összes teszt zöld színű, és a szkript kilépési kódja `0`, akkor az összes teszt sikeresen lefutott.

> [!TIP]
> Unix-szerű shell esetén a `$?` és PowerShell esetén a `$LASTEXITCODE` változó fogja tárolni a legutóbbi kilépési kódot.
