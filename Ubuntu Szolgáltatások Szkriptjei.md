Ez a dokumentáció röviden összefoglalja a Gitea, WebApp, Nginx Reverse Proxy telepítéséhez és konfigurálásához használt [PowerShell szkriptek](../blob/main/scripts/server/gitea-scripts/) főbb funkcióit.

## 1. **[docker-compose.yml](../blob/main/scripts/server/docker-compose.yml)**

- **Cél**: Docker Compose konfiguráció a Gitea környezet szolgáltatásainak meghatározásához és indításához.
- **Szolgáltatások**:
  - **Nginx**:
    - Image: `nginx:latest`.
    - Konténer neve: `$NGINX_CONTAINER_NAME` (környezeti változó alapján, pl. "nginx").
    - Portok: HTTP (`80`) és HTTPS (`443`), környezeti változókból (`NGINX_HTTP_PORT`, `NGINX_HTTPS_PORT`).
    - Kötetetek: Nginx konfiguráció (`nginx.conf`), tanúsítványok (`certs`), logok (`logs`).
    - Függőségek: `gitea` és `webapp` szolgáltatások indulását várja.
  - **Gitea**:
    - Image: `docker.gitea.com/gitea:1.23.7-rootless`.
    - Konténer neve: `$GITEA_CONTAINER_NAME` (pl. "gitea").
    - Kötetetek: Adatok (`gitea/data`), konfiguráció (`gitea/config`), időzóna beállítások (`/etc/timezone`, `/etc/localtime`).
    - Környezeti fájl: `.env` fájl betöltése a Gitea beállításokhoz (pl. domain, port).
  - **WebApp**:
    - Építés: Egyedi Dockerfile alapján a `./webapp` könyvtárból.
    - Konténer neve: `$WEBAPP_CONTAINER_NAME` (pl. "webapp").
    - Környezeti változók: `PORT` (pl. "80"), `DEVMODE` (pl. "false").
    - Környezeti fájl: `.env` fájl betöltése.
- **Hálózat**:
  - `gitea-network`: Bridge típusú hálózat, amely összeköti a szolgáltatásokat.
- **Használat**: A `start-compose.ps1` szkripttel indítható (`docker compose up -d`).

## 2. **[values.ps1](../blob/main/scripts/server/gitea-scripts/values.ps1)**

- **Cél**: Konfigurációs változók tárolása, amelyek a szkriptek és a `docker-compose.yml` működését vezérlik.
- **Tartalom**:
  - **Debug Beállítások**:
    - `EnableJsonBodyLogging`, `EnableNginxConfFileLogging`, `EnableDotEnvFileLogging`: Logolási opciók (`false` alapértelmezett értékkel).
  - **Domainek**:
    - `Gitea`: `git.boilerplate.lan` – Gitea szerver domainje.
    - `WebApp`: `boilerplate.lan` – Webalkalmazás domainje.
  - **Konfiguráció**:
    - `RemoteUser`, `RemoteHost`: Távoli szerver hozzáférési adatok (alapértelmezetten `null`).
    - `HomeDir`: Felhasználói könyvtár (`$env:HOME` vagy `$env:USERPROFILE`).
    - `SSHKeySize`: 4096 bit SSH kulcs mérete.
    - `DockerDir`: `~/docker` – Docker fájlok tárolási helye.
    - `ServerDomain`: A WebApp domainje (`boilerplate.lan`).
  - **Környezeti Változók (`EnvVars`)**:
    - **Gitea**:
      - `GITEA_CONTAINER_NAME`: "gitea" – Konténer neve.
      - `GITEA__server__DOMAIN`: `git.boilerplate.lan` – Gitea domain.
      - `GITEA__server__HTTP_PORT`: "3000" – Gitea port.
      - `GITEA__server__ROOT_URL`: `https://git.boilerplate.lan` – Gitea URL.
      - Egyéb: SQLite3 adatbázis, regisztráció tiltása, SSH letiltása.
    - **Nginx**:
      - `NGINX_CONTAINER_NAME`: "nginx" – Konténer neve.
      - `NGINX_HTTP_PORT`: "80" – HTTP port.
      - `NGINX_HTTPS_PORT`: "443" – HTTPS port.
      - `CERTS_DIR`: "../nginx/certs" – Tanúsítványok elérési útja.
    - **WebApp**:
      - `WEBAPP_CONTAINER_NAME`: "webapp" – Konténer neve.
      - `WEBAPP_PORT`: "80" – WebApp port.
      - `WEBAPP_DOMAIN`: `boilerplate.lan` – WebApp domain.
      - `WEBAPP_DEVMODE`: "false" – Fejlesztési mód tiltása.
  - **API Beállítások**:
    - `BaseUrl`: `https://git.boilerplate.lan/api/v1` – Gitea API alap URL-je.
  - **Időkorlát**:
    - `TimeoutInSeconds`: 5 – Várakozási idő másodpercekben.
  - **Felhasználók**:
    - `Admins`: Admin felhasználó (pl. `admin`, `admin@boilerplate.lan`, jelszó: `admin`).
    - `Users`: Felhasználók listája (pl. Mező György, `mezo.gyorgy`, jelszó: `Password1!`).
  - **Szervezetek, Csapatok, Repók**:
    - `Organizations`: Szervezetek (pl. `Frontend`, `Backend`).
    - `Teams`: Csapatok (pl. `developer`, `reporter`) jogosultságokkal.
    - `TeamAssignments`: Felhasználók hozzárendelése csapatokhoz.
    - `Repositories`: Repók (pl. `Frontend-Repo`, `Backend-Repo`) inicializálási beállításokkal.
- **Kapcsolat a `docker-compose.yml`-lel**: Az `EnvVars` biztosítja a konténer nevek, portok és domainek értékeit, amelyeket a `docker-compose.yml` használ.

## 3. **[Deploy-Gitea.ps1](../blob/main/scripts/server/Deploy-Gitea.ps1)**

- **Cél**: Gitea szerver telepítése távoli gépen SSH-n keresztül.
- **Főbb lépések**:
  - Távoli hozzáférés beállítása (felhasználónév, hoszt).
  - SSH kulcs generálása és feltöltése.
  - Szerver konfigurálása (Docker, Docker Compose, Webmin telepítése, csomagtisztítás, tűzfal konfigurálása).
  - Gitea könyvtárak létrehozása, fájlok feltöltése (docker-compose.yml, tanúsítványok, webapp).
  - Gitea indítása a `setup.ps1` szkripttel.
  - Hozzáférési információk kiírása (URL-ek, admin adatok).

## 4. **[setup.ps1](../blob/main/scripts/server/gitea-scripts/setup.ps1)**

- **Cél**: A Gitea környezet végső beállítása és indítása a távoli szerveren, a `Deploy-Gitea.ps1` által előkészített fájlokkal.
- **Főbb lépések**:
  - **Környezeti fájl létrehozása**:
    - A `create-dotenv.ps1` szkript futtatása a `.env` fájl generálásához, amely a `docker-compose.yml` számára szükséges környezeti változókat tartalmazza (pl. Gitea domain, portok).
  - **Nginx konfiguráció létrehozása**:
    - A `create-nginx-conf.ps1` szkript futtatása az `nginx.conf` fájl generálásához, amely a Gitea és WebApp proxy beállításait tartalmazza.
  - **Könyvtárszerkezet létrehozása**:
    - A `create-dirs.ps1` szkript futtatása a Gitea számára szükséges könyvtárak (pl. `gitea/data`, `gitea/config`) létrehozásához.
  - **Docker Compose indítása**:
    - A `start-compose.ps1` szkript futtatása a `docker-compose.yml` alapján a szolgáltatások (Nginx, Gitea, WebApp) elindításához.
  - **Admin felhasználók létrehozása**:
    - A `create-admin-users.ps1` szkript futtatása admin felhasználók hozzáadásához a Gitea-ban Docker exec paranccsal.
  - **Kapcsolat más szkriptekkel**:
    - Összeköti az előkészítő szkripteket (`create-dotenv.ps1`, `create-nginx-conf.ps1`, stb.), biztosítva, hogy minden szükséges fájl és konfiguráció készen álljon a Gitea indításához.
- **Használat**: A `Deploy-Gitea.ps1` hívja meg a távoli szerveren a `Start-Gitea` függvényben, interaktív SSH kapcsolaton keresztül.

## 5. **[write-message.ps1](../blob/main/scripts/server/gitea-scripts/write-message.ps1)**

- **Cél**: Színes üzenetek kiírása a konzolra logolási és hibakezelési célból.
- **Funkciók**:
  - **Üzenet Típusok**:
    - `Info`: Információs üzenetek (kék színnel).
    - `Error`: Hibák (piros színnel).
    - `Success`: Sikeres műveletek (zöld színnel).
    - `Command`: Parancsok (lila színnel).
    - `Warning`: Figyelmeztetések (sárga színnel).
    - `Default`: Alapértelmezett üzenetek (fehér színnel).
  - **Formátum**:
    - Típus esetén: `[Típus] Üzenet` (pl. `[Info] Művelet kezdése...`).
    - Alapértelmezett esetén: Csak az üzenet, típus nélkül, fehér színnel.
  - **Használat**:
    - Minden szkriptben egységes logolást biztosít, színes kimenettel a jobb olvashatóság érdekében.
  - **Kapcsolat más szkriptekkel**: Minden szkript használja a logoláshoz és hibajelzéshez.

## 6. **[install-certificates.ps1](../blob/main/scripts/server/gitea-scripts/install-certificates.ps1)**

- **Cél**: Tanúsítvány telepítése a távoli gépre az SSL kapcsolatok biztosításához.
- **Főbb lépések**:
  - **Előkészítés**:
    - Ellenőrzi a `/usr/local/share/ca-certificates` könyvtár létezését, ha nem létezik, létrehozza `sudo` paranccsal.
  - **Tanúsítvány Ellenőrzése**:
    - Megkeresi a `rca.crt` tanúsítványfájlt a megadott útvonalon (`$EnvVars.CERTS_DIR` alapján, pl. `../nginx/certs`).
    - Ha nem találja, hibát jelez és kilép.
  - **Tanúsítvány Másolása**:
    - A `rca.crt` fájlt átmásolja a `/usr/local/share/ca-certificates` könyvtárba `sudo` paranccsal.
    - Ellenőrzi, hogy a másolás sikeres volt-e.
  - **Tanúsítványok Frissítése**:
    - Futtatja a `sudo update-ca-certificates` parancsot a rendszer tanúsítványtárának frissítéséhez.
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket és kezeli a hibákat (pl. ha a fájl nem található).
- **Kapcsolat más szkriptekkel**:
  - A `values.ps1` biztosítja a tanúsítványok útvonalát (`CERTS_DIR`).
  - A `Deploy-Gitea.ps1` által feltöltött tanúsítványokat használja.

## 7. **[create-nginx-conf.ps1](../blob/main/scripts/server/gitea-scripts/create-nginx-conf.ps1)**

- **Cél**: Nginx konfigurációs fájl generálása a Gitea és WebApp számára proxy beállításokkal.
- **Főbb lépések**:
  - **Könyvtár Ellenőrzése**:
    - Ellenőrzi a logkönyvtár létezését (`nginx/logs`), ha nem létezik, létrehozza.
  - **Nginx Konfiguráció Generálása**:
    - Létrehoz egy `nginx.conf` fájlt a következő tartalommal:
      - **Alapbeállítások**: 1 worker process, 1024 kapcsolat, logolás (`access.log`, `error.log`).
      - **WebApp Szerver**:
        - HTTP (80) port: Átirányít HTTPS-re (`301 redirect`).
        - HTTPS (443) port: Proxy a WebApp konténerhez (`webapp:80`), SSL tanúsítványok használata (`domain.crt`, `domain.key`).
      - **Gitea Szerver**:
        - HTTP (80) port: Átirányít HTTPS-re.
        - HTTPS (443) port: Proxy a Gitea konténerhez (`gitea:3000`), 512 MB maximális fájlméret, WebSocket támogatás.
  - **Fájl Mentése**:
    - A generált konfigurációt a `nginx` mappába menti (`nginx.conf` néven).
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket.
    - Ha a `Debug.EnableNginxConfFileLogging` igaz, kiírja a fájl tartalmát.
  - **Paraméterek**:
    - `OutputDir`: Kimeneti könyvtár (`nginx`).
    - `LogDir`: Naplókönyvtár (`nginx/logs`).
    - `GiteaDomain`, `WebAppDomain`: Domainek (`git.boilerplate.lan`, `boilerplate.lan`).
    - `GiteaProxyPassHost`, `WebAppProxyPassHost`: Konténer nevek (`gitea`, `webapp`).
    - `GiteaProxyPassPort`, `WebAppProxyPassPort`: Portok (`3000`, `80`).
- **Kapcsolat más szkriptekkel**:
  - A `values.ps1` biztosítja a domaineket és portokat (`EnvVars`).
  - A `setup.ps1` futtatja a végső konfiguráció részeként.

## 8. **[create-dotenv.ps1](../blob/main/scripts/server/gitea-scripts/create-dotenv.ps1)**

- **Cél**: `.env` fájl generálása a környezeti változók tárolására, amelyeket a `docker-compose.yml` használ.
- **Főbb lépések**:

  - **Könyvtár Ellenőrzése**:
    - Ellenőrzi a kimeneti könyvtár létezését (alapértelmezett: a szkript szülőkönyvtára), ha nem létezik, létrehozza.
  - **Környezeti Változók Generálása**:

    - A `values.ps1`-ből származó `EnvVars` hashtable alapján generál egy `.env` fájlt.
    - Példa tartalom:

      ```conf
      GITEA_CONTAINER_NAME=gitea
      GITEA__server__DOMAIN=git.boilerplate.lan
      NGINX_CONTAINER_NAME=nginx
      WEBAPP_PORT=80
      ```

  - **Fájl Mentése**:
    - A generált tartalmat a kimeneti könyvtárba menti `.env` néven, UTF-8 kódolással.
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket.
    - Ha a `Debug.EnableDotEnvFileLogging` igaz, kiírja a fájl tartalmát.
  - **Paraméterek**:
    - `EnvVars`: A környezeti változókat tartalmazó hashtable (`$EnvVars`).
    - `OutputDir`: Kimeneti könyvtár.
    - `FileName`: Fájlnév (alapértelmezett: `.env`).

- **Kapcsolat más szkriptekkel**:
  - A `values.ps1` biztosítja az `EnvVars` adatokat.
  - A `setup.ps1` futtatja a Docker Compose előkészítéseként.

## 9. **[create-dirs.ps1](../blob/main/scripts/server/gitea-scripts/create-dirs.ps1)**

- **Cél**: Gitea könyvtárszerkezet létrehozása a távoli szerveren a Docker kötetek számára.
- **Főbb lépések**:
  - **Könyvtárak Meghatározása**:
    - `giteaBaseDir`: `gitea` mappa a szkript szülőkönyvtárában.
    - `configDir`: `gitea/config` – Gitea konfigurációs fájlok.
    - `dataDir`: `gitea/data` – Gitea adatfájlok.
  - **Könyvtárak Létrehozása**:
    - Ellenőrzi a `gitea`, `gitea/config`, és `gitea/data` mappák létezését.
    - Ha nem léteznek, létrehozza őket a `New-Item` paranccsal.
    - Ha már léteznek, figyelmeztetést jelez.
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket (pl. "Created directory: gitea").
    - Hibák esetén (pl. írási jogosultság hiánya) hibaüzenetet ír ki.
- **Kapcsolat más szkriptekkel**:
  - A `setup.ps1` futtatja a Gitea környezet előkészítéseként.
  - A `docker-compose.yml` által használt kötetek mappáit készíti elő.

## 10. **[start-compose.ps1](../blob/main/scripts/server/gitea-scripts/start-compose.ps1)**

- **Cél**: Docker Compose szolgáltatások indítása a `docker-compose.yml` fájl alapján.
- **Főbb lépések**:
  - **Könyvtárváltás**:
    - Elmenti az aktuális könyvtárat, majd átvált a `docker-compose.yml` fájl könyvtárába (a szkript szülőkönyvtára).
  - **Docker Compose Indítása**:
    - Futtatja a `sudo docker compose up -d` parancsot, amely:
      - Elindítja a szolgáltatásokat (`nginx`, `gitea`, `webapp`) háttérben (`-d`).
      - A `docker-compose.yml` fájlt használja a konfigurációhoz.
  - **Visszatérés**:
    - Visszatér az eredeti könyvtárba a művelet befejezése után.
  - **Logolás**:
    - A `write-message.ps1` szkripttel logolja az indítási folyamatot.
- **Kapcsolat más szkriptekkel**:
  - A `setup.ps1` futtatja a Gitea környezet indításának részeként.
  - A `docker-compose.yml` fájlt használja a szolgáltatások meghatározásához.

## 11. **[create-admin-users.ps1](../blob/main/scripts/server/gitea-scripts/create-admin-users.ps1)**

- **Cél**: Admin felhasználók létrehozása a Gitea-ban a Docker konténerben.
- **Főbb lépések**:

  - **Várakozás**:
    - Várakozik `$TimeoutInSeconds` másodpercet (alapértelmezett: 5), hogy a Gitea szolgáltatás teljesen elinduljon.
  - **Felhasználók Létrehozása**:

    - A `values.ps1`-ből származó `$Admins` tömb alapján iterál (pl. `admin` felhasználó).
    - Minden admin számára futtat egy parancsot:

      ```bash
      docker compose exec gitea gitea admin user create --admin --username 'admin' --email 'admin@boilerplate.lan' --password 'admin'
      ```

  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket (pl. "Created user: admin").
    - Hibák esetén (pl. Gitea nem elérhető) hibaüzenetet ír ki.
  - **Paraméterek**:
    - `Username`, `Email`, `Password`: Admin felhasználó adatai.
    - `DockerComposeService`: Szolgáltatás neve (alapértelmezett: `gitea`).

- **Kapcsolat más szkriptekkel**:
  - A `setup.ps1` futtatja a Gitea indítása után.
  - A `values.ps1` biztosítja az admin adatokat (`$Admins`).

## 12. **[create-users.ps1](../blob/main/scripts/server/gitea-scripts/create-users.ps1)**

- **Cél**: Normál felhasználók létrehozása a Gitea-ban a Gitea API-n keresztül.
- **Főbb lépések**:
  - **Várakozás**:
    - Várakozik `$TimeoutInSeconds` másodpercet (alapértelmezett: 5), hogy a Gitea szolgáltatás és API elérhető legyen.
  - **Felhasználók Létrehozása**:
    - A `values.ps1`-ből származó `$Users` tömb alapján iterál (pl. Mező György, `mezo.gyorgy`).
    - Minden felhasználó számára API kérést küld:
      - **URL**: `https://git.boilerplate.lan/api/v1/admin/users` (POST).
      - **Body**: JSON objektum a felhasználó adataival (`username`, `email`, `password`, `full_name`, `must_change_password: true`).
    - A kérést a `send-api-request.ps1` szkripttel hajtja végre, admin hitelesítéssel (`admin` felhasználó, jelszó: `admin`).
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket (pl. "Created user: mezo.gyorgy").
    - Hibák esetén (pl. API nem elérhető) hibaüzenetet ír ki.
  - **Paraméterek**:
    - `FullName`, `Username`, `Email`, `Password`: Felhasználó adatai.
    - `ApiBaseUrl`: API URL (alapértelmezett: `https://git.boilerplate.lan/api/v1`).
    - `AdminUsername`, `AdminPassword`: Admin hitelesítési adatok (alapértelmezett: `admin`).
- **Kapcsolat más szkriptekkel**:
  - A `values.ps1` biztosítja a felhasználói adatokat (`$Users`) és az API URL-t.
  - A `send-api-request.ps1` kezeli az API kéréseket.

## 13. **[create-organization.ps1](../blob/main/scripts/server/gitea-scripts/create-organization.ps1)**

- **Cél**: Szervezetek létrehozása a Gitea-ban a Gitea API-n keresztül.
- **Főbb lépések**:
  - **Szervezetek Létrehozása**:
    - A `values.ps1`-ből származó `$Organizations` tömb alapján iterál (pl. `Frontend`, `Backend`).
    - Minden szervezet számára API kérést küld:
      - **URL**: `https://git.boilerplate.lan/api/v1/orgs` (POST).
      - **Body**: JSON objektum a szervezet adataival (`username`, `description`, `repo_admin_change_team_access`).
    - A kérést a `send-api-request.ps1` szkripttel hajtja végre, admin hitelesítéssel.
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket (pl. "Created organization: Frontend").
    - Hibák esetén (pl. már létező szervezet) hibaüzenetet ír ki.
  - **Paraméterek**:
    - `Organization`: Szervezet adatai hashtable formában (`$Organizations` elemei).
    - `AdminUsername`, `AdminPassword`: Admin hitelesítési adatok.
    - `ApiBaseUrl`: API URL (alapértelmezett: `https://git.boilerplate.lan/api/v1`).
- **Kapcsolat más szkriptekkel**:
  - A `values.ps1` biztosítja a szervezetek adatait (`$Organizations`).
  - A `send-api-request.ps1` kezeli az API kéréseket.

## 14. **[create-teams.ps1](../blob/main/scripts/server/gitea-scripts/create-teams.ps1)**

- **Cél**: Csapatok létrehozása a Gitea szervezetekben a Gitea API-n keresztül.
- **Főbb lépések**:
  - **Csapatok Létrehozása**:
    - A `values.ps1`-ből származó `$Organizations` és `$Teams` alapján iterál.
    - Minden szervezethez (`Frontend`, `Backend`) és csapathoz (`developer`, `reporter`):
      - API kérést küld:
        - **URL**: `https://git.boilerplate.lan/api/v1/orgs/{org}/teams` (POST).
        - **Body**: JSON objektum a csapat adataival (`name`, `description`, `can_create_org_repo`, `includes_all_repositories`, `permission`, `units`, `units_map`).
      - A kérést a `send-api-request.ps1` szkripttel hajtja végre, admin hitelesítéssel.
  - **Jogosultságok**:
    - `developer`: Írási jogok a kódhoz, pull requestekhez, projektekhez.
    - `reporter`: Olvasási jogok, issue jelentési lehetőség.
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket (pl. "Created team: developer in organization: Frontend").
    - Hibák esetén (pl. jogosultsági probléma) hibaüzenetet ír ki.
  - **Paraméterek**:
    - `Team`: Csapat adatai hashtable formában (`$Teams` elemei).
    - `OrganizationUsername`: Szervezet neve (pl. `Frontend`).
    - `AdminUsername`, `AdminPassword`: Admin hitelesítési adatok.
    - `ApiBaseUrl`: API URL.
- **Kapcsolat más szkriptekkel**:
  - A `values.ps1` biztosítja a csapatok és szervezetek adatait (`$Teams`, `$Organizations`).
  - A `send-api-request.ps1` kezeli az API kéréseket.

## 15. **[assign-users-to-teams.ps1](../blob/main/scripts/server/gitea-scripts/assign-users-to-teams.ps1)**

- **Cél**: Felhasználók hozzárendelése a Gitea csapatokhoz a Gitea API-n keresztül.
- **Főbb lépések**:
  - **Csapatok Lekérdezése**:
    - Minden szervezethez (`Frontend`, `Backend`):
      - API kérést küld a csapatok lekérdezésére:
        - **URL**: `https://git.boilerplate.lan/api/v1/orgs/{org}/teams` (GET).
      - Kiválasztja a megfelelő csapatot (`developer`, `reporter`, `Owners`) a `name` alapján, és visszadja annak `id`-jét.
  - **Felhasználók Hozzárendelése**:
    - A `values.ps1`-ből származó `$TeamAssignments` alapján iterál.
    - Példa: `Frontend` szervezet `developer` csapatához `mezo.gyorgy` és `toth.laci` hozzárendelése.
    - API kérést küld minden felhasználóhoz:
      - **URL**: `https://git.boilerplate.lan/api/v1/teams/{id}/members/{username}` (PUT).
      - A kérést a `send-api-request.ps1` szkripttel hajtja végre, admin hitelesítéssel.
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket (pl. "\[Success\] Added user 'mezo.gyorgy' to team ID 1").
    - Ha egy csapat nem található, kihagyja és hibaüzenetet ír ki.
  - **Paraméterek**:
    - `TeamId`: Csapat azonosító.
    - `Username`: Hozzárendelendő felhasználó neve.
    - `OrganizationUsername`: Szervezet neve.
    - `AdminUsername`, `AdminPassword`: Admin hitelesítési adatok.
    - `ApiBaseUrl`: API URL.
- **Kapcsolat más szkriptekkel**:
  - A `values.ps1` biztosítja a hozzárendelési adatokat (`$TeamAssignments`).
  - A `send-api-request.ps1` kezeli az API kéréseket.

## 16. **[create-repos.ps1](../blob/main/scripts/server/gitea-scripts/create-repos.ps1)**

- **Cél**: Repók létrehozása a Gitea szervezetekben a Gitea API-n keresztül.
- **Főbb lépések**:
  - **Repók Létrehozása**:
    - A `values.ps1`-ből származó `$Repositories` alapján iterál (pl. `Frontend-Repo`, `Backend-Repo`).
    - Minden repó számára API kérést küld:
      - **URL**: `https://git.boilerplate.lan/api/v1/orgs/{org}/repos` (POST).
      - **Body**: JSON objektum a repó adataival:
        - `name`: Repó neve (pl. `Frontend-Repo`).
        - `description`: Leírás (pl. "Main repository for Frontend").
        - `private`: Nyilvános/privát (alapértelmezett: `false`).
        - `default_branch`: `main`.
        - `auto_init`: Automatikus inicializálás (alapértelmezett: `true`).
        - `gitignores`: Gitignore sablonok (pl. "Node,VisualStudioCode").
        - `readme`: README sablon (pl. "Default").
    - A kérést a `send-api-request.ps1` szkripttel hajtja végre, admin hitelesítéssel.
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket (pl. "Created repository 'Frontend-Repo' in organization 'Frontend'").
    - Hibák esetén (pl. már létező repó) hibaüzenetet ír ki.
  - **Paraméterek**:
    - `OrganizationUsername`: Szervezet neve (pl. `Frontend`).
    - `RepoName`: Repó neve.
    - `AdminUsername`, `AdminPassword`: Admin hitelesítési adatok.
    - `ApiBaseUrl`: API URL.
    - `Description`, `Private`, `AutoInit`, `Gitignore`, `Readme`: Repó beállítások.
- **Kapcsolat más szkriptekkel**:
  - A `values.ps1` biztosítja a repóok adatait (`$Repositories`).
  - A `send-api-request.ps1` kezeli az API kéréseket.

## 17. **[enable-auto-backup.ps1](../blob/main/scripts/server/gitea-scripts/backup/enable-auto-backup.ps1)**

- **Cél**: Automatikus Gitea backup rendszer beállítása Systemd szolgáltatás és timer segítségével a távoli szerveren.
- **Főbb lépések**:
  - **Ellenőrzés**: Megvizsgálja, hogy a `gitea-backup.ps1` szkript létezik-e a megadott útvonalon (`$BackupScript`).
  - **Végrehajthatóvá tétele**: A `chmod +x` paranccsal végrehajthatóvá teszi a backup szkriptet.
  - **Systemd Service Fájl Létrehozása**:
    - Létrehoz egy `gitea-backup.service` fájlt az `/etc/systemd/system/` könyvtárban, amely:
      - Leírja a Gitea backup szolgáltatást.
      - A `network.target` és `docker.service` után indul.
      - `oneshot` típusú, `ubuntu` felhasználóval fut.
      - A `gitea-backup.ps1` szkriptet indítja a `$BackupDir` munkakönyvtárból.
  - **Systemd Timer Fájl Létrehozása**:
    - Létrehoz egy `gitea-backup.timer` fájlt az `/etc/systemd/system/` könyvtárban, amely:
      - Napi futtatást állít be (`OnCalendar=daily`).
      - `Persistent=true` beállítással biztosítja, hogy a kihagyott futtatások pótolva legyenek.
  - **Systemd Konfiguráció Aktiválása**:
    - Futtatja a `systemctl daemon-reload` parancsot a konfiguráció frissítéséhez.
    - Engedélyezi és elindítja a `gitea-backup.timer`-t a `systemctl enable` és `systemctl start` parancsokkal.
  - **Logolás és Hibakezelés**:
    - A `write-message.ps1` szkripttel logolja a lépéseket (pl. "Systemd setup completed").
    - Hibák esetén (pl. szkript nem található) hibaüzenetet ír ki és kilép.
- **Kapcsolat más szkriptekkel**:
  - A `write-message.ps1` szkriptet importálja a logoláshoz.
  - A `gitea-backup.ps1` szkriptet használja a backup logikájának végrehajtásához.

## 18. **[gitea-backup.ps1](../blob/main/scripts/server/gitea-scripts/backup/gitea-backup.ps1)**

- **Cél**: Gitea adatbázis és fájlok backup-jának létrehozása, majd áthelyezése a backup könyvtárba.
- **Főbb lépések**:
  - **Indítás Naplózása**: A backup indulásának időpontját rögzíti a `gitea-backup.log` fájlba.
  - **Gitea Dump Létrehozása**:
    - A `docker compose exec gitea gitea dump` paranccsal létrehoz egy ZIP fájlt a Gitea adatbázisról és fájlokról a `/home/ubuntu/services/gitea/data/` könyvtárban.
    - A kimenetet és hibákat a `gitea-backup.log` fájlba irányítja.
    - Ha a parancs sikertelen, hibát jelez és kilép.
  - **Backup Áthelyezése**:
    - A generált ZIP fájlt (`*.zip`) áthelyezi a `$BackupDir` (`/home/ubuntu/services/gitea-backups`) könyvtárba a `Move-Item` paranccsal.
    - A művelet sikerességét ellenőrzi, és a befejezés időpontját naplózza.
  - **Logolás és Hibakezelés**:
    - A lépéseket közvetlenül a `gitea-backup.log` fájlba írja (`[Info]`, `[Success]`, `[Error]` előtaggal).
    - Hibák esetén (pl. áthelyezési hiba) hibaüzenetet rögzít és kilép.
- **Kapcsolat más szkriptekkel**:
  - Az `enable-auto-backup.ps1` szkript által ütemezve fut.
  - A `docker-compose.yml` fájlt használja a Gitea konténer eléréséhez.

## 19. **[enable-webapp-backup.ps1](../blob/main/scripts/server/gitea-scripts/backup/enable-webapp-backup.ps1)**

- **Cél**: Automatikus adatmentés beállítása a weblap számára egy systemd időzítő által meghívott szolgáltatás segítségével.
- **Főbb lépések**:
  - **Bash szkript lérehozása**:
    - Létrehozza a `webapp-backup.sh` szkriptet ugyan abban mappában ahol ez a szkript is találhatő.
      - A szkript feladata biztosnági mentést készíte a weblap adatiról a `/home/ubuntu/services/webapp-backups` mappába.
  - **Systemd service létrehozása**:
    - Létrehozza a `webapp-backup.service` systemd szolgáltatást, amely:
      - Az `ubuntu` felhasználóként fut.
      - Lefuttatja a létrehozott `webapp-backup.sh` bash szkriptet.
      - A futtatás végeztével leáll.
  - **Systemd timer létrehozása**:
    - Létrehozza a `webapp-backup.timer` systemd időzítőt, amely:
      - A hálózati kapcsolat felállása után indul.
      - Minden nap egyszer fut le, a legelső lehetséges alkalommal.
      - Futásakor elindítja a `webapp-backup.service` systemd szolgáltatásat.
  - **Systemd timer**:
    - Újratölti a systemd szolgáltatásokat a `systemctl daemon-reload` paracsal.
    - Engedélyezi és elindítja a `webapp-backup.timer`-t a `systemctl enable --now webapp-backup.timer` parancsal.
- **Kapcsolat más szkriptekkel**:
  - Meghívja `write-message.ps1` szkriptet a logoló funció importálásához.

## 20. **[repos/setup.ps1](../blob/main/scripts/server/gitea-scripts/repos/setup.ps1)**

- **Cél**: A Gitea repo-k felállítása és issue-k létrehozása.
- **Főbb lépések**:
  - Repo fájlok létrehozása
  - Branch-ek létrehozása
  - Commit-ok létrehozása
  - Repok feltöltése
  - Issue-k lérehozása
- **Kapcsolat más szkriptekkel**:
  - Importálja az `imports.psm1` modult ami meghívja `values.ps1` és `write-message.ps1` szkripteket.
