## Előkövetelmények

- Sikeresen feltelepített projekt
- Linux környezet és a következő parancsok:
  - `pwsh`
  - `id`
  - `wg-quick`
  - `ssh`
  - `dhcping`
  - `sudo` (ha nem a **root** felhasználó futtatja a szkriptet)

> [!TIP]
> Windows-on ajánlott a [WSL 2](https://learn.microsoft.com/en-us/windows/wsl/) használata.

## Folyamat

1. Futtassa le a [scripts/tests/mikrotik.ps1](../blob/main/scripts/tests/mikrotik.ps1) szkriptet.
2. Ha szükséges, adja meg a `sudo` számára a szükséges jelszót.
3. Ha az összes teszt zöld színű, és a szkript kilépési kódja `0`, akkor az összes teszt sikeresen lefutott.

> [!NOTE]
> Shell szkriptek esetén a `$?` és Powershell esetén a `$LASTEXITCODE` változó fogja tárolni a kilépési kódot.
