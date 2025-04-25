## Előkövetelmények

- Sikeresen feltelepített projekt
- Linux/Windows környezet és a következő parancsok:
  - `pwsh`
  - `ssh`
  - `ssh-keygen`
  - `sudo` (Linuxon, ha nem a **root** felhasználó futtatja a szkriptet)

## Folyamat

1. A tesztelési folyamat a [szolgáltatások telepítése](./Ubuntu-Szerver-Telepítése#3.-A-Deploy-Gitea.ps1-szkript-futtatása) közben zajlik és a **példa kimenet**-ben láthatjuk, hogy a telepítéskor mi sikerült és mi bukott el.
2. Ha szükséges, adjuk meg a `sudo` számára a megfelelő jelszót.

3. Ha a sor elején a `[Success]` szöveget látjuk a teszt sikeres, viszont ha a `[Error]` szöveget, akkor a teszt elbukott. \
   (Mappa létrehozáskor, ha az "Already exists" szöveget látjuk, akkor is sikeres, hiszen létezik a mappa).

> [!TIP]
> PowerShell esetén a `$LASTEXITCODE` változó fogja tárolni a legutóbbi kilépési kódot.  
> Api kéréseknél pedig a 2xx (pl: 201 Created) kód fogja jelezni a sikerességet.

## Legutóbbi tesztek eredményei

![time](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2Ftimestamp.json) ![summary](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2Fsummary.json)

| Feltétel                                                    |                                                                           Eredmény                                                                            |
| :---------------------------------------------------------- | :-----------------------------------------------------------------------------------------------------------------------------------------------------------: |
| Távoli hozzáférés beállítása.                               | ![01](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F01.json) |
| SSH hitelesítés beállítása.                                 | ![02](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F02.json) |
| Szerver konfigurálása.                                      | ![03](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F03.json) |
| Gitea könyvtárak létrehozása a távoli szerveren.            | ![04](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F04.json) |
| Nginx tanúsítvány könyvtár létrehozása a távoli szerveren.  | ![05](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F05.json) |
| Gitea szkriptek feltöltése a távoli szerverre.              | ![06](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F06.json) |
| Végrehajtható jogosultságok beállítása a setup.ps1 számára. | ![07](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F07.json) |
| Docker Compose fájl feltöltése a távoli szerverre.          | ![08](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F08.json) |
| Tanúsítványok feltöltése a távoli szerverre.                | ![09](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F09.json) |
| Webapp feltöltése a távoli szerverre.                       | ![10](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F10.json) |
| .env fájl generálása.                                       | ![11](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F11.json) |
| Nginx konfigurációs fájl generálása.                        | ![12](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F12.json) |
| Gitea könyvtárak létrehozása.                               | ![13](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F13.json) |
| Docker Compose szolgáltatások indítása.                     | ![14](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F14.json) |
| Admin felhasználók létrehozása.                             | ![15](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F15.json) |
| Gitea környezet beállítása.                                 | ![16](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F16.json) |
| Normál felhasználók létrehozása.                            | ![17](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F17.json) |
| Szervezetek létrehozása.                                    | ![18](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F18.json) |
| Csapatok létrehozása.                                       | ![19](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F19.json) |
| Felhasználók hozzárendelése csapatokhoz.                    | ![20](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F20.json) |
| Repozitóriumok létrehozása.                                 | ![21](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F21.json) |
| Hozzáférési információk kiírása.                            | ![22](https://img.shields.io/endpoint?url=https%3A%2F%2Fraw.githubusercontent.com%2FOE-NIK-projects%2FDevEnv-WebService%2Frefs%2Fheads%2F_services%2F22.json) |
