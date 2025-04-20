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

| Szolgáltatás | Aldomain                |
| ------------ | ----------------------- |
| gitea        | `gitea.boilerplate.lan` |
| webapp       | `boilerplate.lan`       |
| webapp       | `www.boilerplate.lan`   |

## Docker konténerek

| Név    | Port    |
| ------ | ------- |
| Nginx  | 80, 443 |
| Webapp | -       |
| Gitea  | -       |

## Docker hálózatok

| Név            | Engedélyezett hálózatok |
| -------------- | ----------------------- |
| docker_default | 0.0.0.0/24              |

## Docker kötetek

| Konténer | Elérési útvonal       | Elérési útvonal (Konténer) |
| -------- | --------------------- | -------------------------- |
| Nginx    | ~/docker/nginx        | /etc/nginx                 |
| Webapp   | ~/docker/webapp       | /app                       |
| Gitea    | ~/docker/gitea/config | /etc/gitea                 |
| Gitea    | ~/docker/gitea/data   | /var/lib/gitea             |

## Szkriptek

- [Alap szerver beállítások] (TODO)
- [Gitea konfiguráció] (../blob/main/scripts/server/gitea-scripts/setup.ps1)
- [Nginx konfiguráció] (TODO)
- [Webapp konfiguráció] (TODO)
- [Docker compose](../blob/main/scripts/server/docker-compose.yml)
