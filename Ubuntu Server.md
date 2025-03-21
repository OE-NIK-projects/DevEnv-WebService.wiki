# Ubuntu Server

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

| Név        | Port |
| ---------- | ---- |
| SSH        | 22   |
| Nginx      | 80   |
| Gitlab SSH | 2424 |

## Reverse Proxy (Nginx)

| Szolgáltatás | Aldomain                |
| ------------ | ----------------------- |
| gitlab       | `gitlab.boilerplate.hu` |
| webapp       | `boilerplate.hu`        |
| webapp       | `www.boilerplate.hu`    |

## Docker konténerek

| Név    | Port |
| ------ | ---- |
| Nginx  | 80   |
| Webapp | -    |
| Gitlab | -    |

## Docker hálózatok

| Név            | Engedélyezett hálózatok |
| -------------- | ----------------------- |
| docker_default | 0.0.0.0/24              |

## Docker kötetek

| Konténer | Elérési útvonal        | Elérési útvonal (Konténer) |
| -------- | ---------------------- | -------------------------- |
| Nginx    | ~/docker/nginx         | /etc/nginx                 |
| Webapp   | ~/docker/webapp        | /app                       |
| Gitlab   | ~/docker/gitlab/config | /etc/gitlab                |
| Gitlab   | ~/docker/gitlab/logs   | /var/log/gitlab            |
| Gitlab   | ~/docker/gitlab/data   | /var/gitlab                |

## Szkriptek

- [Távoli elérés] (Part of Deploy-Gitlab.ps1)
- [Alap szerver beállítások] (Part of Deploy-Gitlab.ps1)
- [Gitlab konfiguráció] (Part of Deploy-Gitlab.ps1)
- [Nginx konfiguráció] (WIP)
- [Webapp konfiguráció] (WIP)
- [Elérési/Bejelentkezési adatok] (Part of Deploy-Gitlab.ps1)
- [Docker compose](../blob/main/config/scripts/server/docker-compose.yml)
