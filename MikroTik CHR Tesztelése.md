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
2. Ha szükséges, adja meg a `sudo` számára a megfelelő jelszót.
3. Ha a sor elején a `[PASSED]` szöveget látjuk a teszt sikeres, viszont ha a `[FAILED]` szöveget, akkor a teszt elbukott.
4. A tesztelés akkor sikeres, ha egyik teszt sem bokott el.

> [!TIP]
> Unix-szerű shell esetén a `$?` és PowerShell esetén a `$LASTEXITCODE` változó fogja tárolni a legutóbbi kilépési kódot. A szkript ezt a hibák számára állítja át.

## Legutóbbi tesztek eredményei

![time](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2Ftimestamp.json) ![summary](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2Fsummary.json)

| Feltétel                                          |                                                                         Eredmény                                                                         |
| :------------------------------------------------ | :------------------------------------------------------------------------------------------------------------------------------------------------------: |
| A `wg-quick up` parancs sikeresen lefutott.       | ![01](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F01.json) |
| A forgalomirányító WireGuard interfésze elérhető. | ![02](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F02.json) |
| A **22**-es port blokkolva van.                   | ![03](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F03.json) |
| A **80**-as port blokkolva van.                   | ![04](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F04.json) |
| WireGuard-on keresztül a **22**-es port elérhető. | ![05](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F05.json) |
| WireGuard-on keresztül a **80**-as port elérhető. | ![06](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F06.json) |
| A **router.lan** DNS név lekérhető.               | ![07](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F07.json) |
| SSH autentikáció publikus kulccsal sikeres.       | ![08](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F08.json) |
| A `wg-quick down` parancs sikeresen lefutott.     | ![09](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F09.json) |
| Sikeresen adott a DHCP szerver IP címet.          | ![10](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_mtr%2F10.json) |
