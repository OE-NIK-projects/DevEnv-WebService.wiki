**Ubuntu szerver verzió: 24.04.2 LTS**

## Alap felhasználó

| Név    | Jelszó     | Csoportok    |
| ------ | ---------- | ------------ |
| ubuntu | Password1! | sudo, docker |

## Interfészek

| Név   | Cím           | CIDR | MAC               | Típus                           |
| ----- | ------------- | ---- | ----------------- | ------------------------------- |
| ens33 | 192.168.11.11 | /24  | 00:00:00:00:11:11 | DHCP foglalás (statikus bérlet) |

## Szolgáltatások

| Név    | Port    |
| ------ | ------- |
| SSH    | 22      |
| Nginx  | 80, 443 |
| Webmin | 10000   |

## Tűzfal (ufw)

| Név    | Port  | Típus    |
| ------ | ----- | -------- |
| SSH    | 22    | tcp, udp |
| Nginx  | 80    | tcp, udp |
| Nginx  | 443   | tcp, udp |
| Webmin | 10000 | tcp, udp |

## Reverse Proxy (Nginx)

| Szolgáltatás | Aldomain                 |
| ------------ | ------------------------ |
| webapp       | `boilerplate.lan`        |
| webapp       | `web.boilerplate.lan`    |
| gitea        | `git.boilerplate.lan`    |
| webmin       | `webmin.boilerplate.lan` |

## Docker konténerek

A szolgáltatások a [docker-compose.yml](../blob/main/scripts/server/docker-compose.yml) fájlban vannak összefoglalva.

Docker Compose fájl [dokumentációja](Ubuntu-Szolgáltatások-Szkriptjei#1-docker-composeyml).

| Név    | Image                                                                                                             | Konténer neve | Portok  | Környezeti változók                                  | Függőségek        |
| ------ | ----------------------------------------------------------------------------------------------------------------- | ------------- | ------- | ---------------------------------------------------- | ----------------- |
| Nginx  | `nginx:latest`                                                                                                    | `nginx`       | 80, 443 | `NGINX_HTTP_PORT`, `NGINX_HTTPS_PORT` `.env` fájlból | `gitea`, `webapp` |
| Gitea  | `docker.gitea.com/gitea:1.23.7-rootless`                                                                          | `gitea`       | -       | `GITEA__server__DOMAIN` `.env` fájlból               | -                 |
| Webapp | Egyedi [Dockerfile](../blob/main/config/server/webapp/Dockerfile) ([`webapp`](../tree/main/config/server/webapp)) | `webapp`      | -       | `PORT`, `DEVMODE`, `.env` fájlból                    | -                 |

## Docker hálózatok

| Név           | Típus  | Leírás                                                |
| ------------- | ------ | ----------------------------------------------------- |
| gitea-network | Bridge | Összeköti a `nginx`, `gitea` és `webapp` konténereket |

## Docker kötetek

| Konténer | Elérési útvonal (Hoszt)   | Elérési útvonal (Konténer) | Leírás                                  |
| -------- | ------------------------- | -------------------------- | --------------------------------------- |
| Nginx    | ~/docker/nginx/nginx.conf | /etc/nginx/nginx.conf      | Nginx konfigurációs fájl (csak olvasás) |
| Nginx    | ~/docker/nginx/certs      | /etc/nginx/certs           | SSL tanúsítványok (csak olvasás)        |
| Nginx    | ~/docker/nginx/logs       | /var/log/nginx             | Nginx logok                             |
| Gitea    | ~/docker/gitea/config     | /etc/gitea                 | Gitea konfigurációs fájlok              |
| Gitea    | ~/docker/gitea/data       | /var/lib/gitea             | Gitea adatfájlok (pl. repók, adatbázis) |
| Gitea    | /etc/timezone             | /etc/timezone              | Időzóna beállítások (csak olvasás)      |
| Gitea    | /etc/localtime            | /etc/localtime             | Helyi idő beállítások (csak olvasás)    |
| WebApp   | ~/docker/webapp           | /app                       | Webalkalmazás fájljai                   |

## Biztonsági mentés

A biztonsági mentés naponta, 00:00-kor hajtódik végre Systemd szolgáltatás és időzítő segítségével, a kihagyott futásokat pótólja.

Biztonsági mentés [dokumentációja](Ubuntu-Szolgáltatások-Szkriptjei#17-enable-auto-backupps1)

| Fájl                                                                                                  | Elérési útvonal                 | Leírás                                                       |
| ----------------------------------------------------------------------------------------------------- | ------------------------------- | ------------------------------------------------------------ |
| gitea-dump-\*.zip                                                                                     | ~/services/gitea-backups        | Gitea beépített dump parancsával létrejött biztonsági mentés |
| gitea-backup.log                                                                                      | ~/services/gitea-backups        | Biztonsági mentés közben bővülő naplófájl                    |
| [gitea-backup.ps1](../blob/main/scripts/server/gitea-scripts/backup/gitea-backup.ps1)                 | ~/services/gitea-scripts/backup | Biztonsági mentést végrehajtó szkript                        |
| [enable-auto-backup.ps1](../blob/main/scripts/server/gitea-scripts/backup/enable-auto-backup.ps1)     | ~/services/gitea-scripts/backup | Biztonsági mentést konfiguráló szkript                       |
| [enable-webapp-backup.ps1](../blob/main/scripts/server/gitea-scripts/backup/enable-webapp-backup.ps1) | ~/services/gitea-scripts/backup | Weblap adatainak biztonsági mentését konfiguráló szkript     |
| *.json                                                                                                | ~/services/webapp-backups       | Weblap adatainak biztonsági mentései                         |

## Szkriptek

- [Szkriptek](../blob/main/scripts/server/gitea-scripts/)
- [Szkriptek dokumentációja](Ubuntu-Szolgáltatások-Szkriptjei)
