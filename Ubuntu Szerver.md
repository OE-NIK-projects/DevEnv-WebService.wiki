Ubuntu Server verzió: 24.04.2 LTS

## Alap felhasználó

| Név    | Jelszó | Csoportok    |
| ------ | ------ | ------------ |
| ubuntu | ubuntu | sudo, docker |

## Interfészek

| Név   | Cím           | CIDR |          |
| ----- | ------------- | ---- | -------- |
| ens33 | 192.168.11.11 | /24  | Statikus |

## Szolgáltatások

| Név   | Port |
| ----- | ---- |
| SSH   | 22   |
| Nginx | 80   |

## Reverse Proxy (Nginx)

| Szolgáltatás | Aldomain              |
| ------------ | --------------------- |
| gitea        | `git.boilerplate.lan` |
| webapp       | `web.boilerplate.lan` |
| webapp       | `boilerplate.lan`     |

## Docker konténerek

A szolgáltatások a [docker-compose.yml](../blob/main/scripts/server/docker-compose.yml) fájlban vannak összefoglalva

Docker Compose fájl [dokumentáció](./Ubuntu%20Szolgáltatások%20Szkriptjei.md)

| Név    | Image                                                                                                               | Konténer neve | Portok  | Környezeti változók                                  | Függőségek        |
| ------ | ------------------------------------------------------------------------------------------------------------------- | ------------- | ------- | ---------------------------------------------------- | ----------------- |
| Nginx  | `nginx:latest`                                                                                                      | `nginx`       | 80, 443 | `NGINX_HTTP_PORT`, `NGINX_HTTPS_PORT` `.env` fájlból | `gitea`, `webapp` |
| Gitea  | `docker.gitea.com/gitea:1.23.7-rootless`                                                                            | `gitea`       | -       | `GITEA__server__DOMAIN` `.env` fájlból               | -                 |
| Webapp | Egyedi [Dockerfile](../blob/main/config/server/webapp/Dockerfile) ([`./webapp`](../tree/main/config/server/webapp)) | `webapp`      | -       | `PORT`, `DEVMODE`, `.env` fájlból                    | -                 |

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

## Szkriptek

- [Szkriptek](../blob/main/scripts/server/gitea-scripts/)
- [Szkriptek dokumentációja](./Ubuntu%20Szolgáltatások%20Szkriptjei.md)
