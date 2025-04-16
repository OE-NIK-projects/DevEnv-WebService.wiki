RouterOS verzió: 7.18

## Alap felhasználó

| Név   | Jelszó     |
| ----- | ---------- |
| admin | lalilulelo |

## Interfészek

| Név    | Cím          | CIDR |          |
| ------ | ------------ | ---- | -------- |
| ether1 | 10.0.0.128   | /24  | DHCP     |
| ether2 | 192.168.11.1 | /24  | Statikus |
| wg     | 172.16.0.1   | /24  | Statikus |

## Szolgáltatások

A router elérhető SSH vagy a webes kezelőfelülete használatával WireGuard VPN-en keresztül.
A belső hálózat számára a router biztosít DHCP és DNS szolgáltatásokat.

| Név                          | Port | Protokoll | Engedélyezett hálózatok        |
| ---------------------------- | ---- | --------- | ------------------------------ |
| SSH                          | 22   | TCP       | 172.16.0.0/24                  |
| DNS                          | 53   | TCP/UDP   | 172.16.0.0/24, 192.168.11.0/24 |
| DHCP                         | 67   | UDP       | 192.168.11.0/24                |
| WebFig (webes kezelőfelület) | 80   | TCP       | 172.16.0.0/24                  |
| WireGuard VPN                | 7172 | UDP       | 0.0.0.0/0                      |

## DNS

A router DNS szervere a Google `8.8.8.8` DNS szerverét használja és statikus bejegyzésekkel is rendelkezik.

### Statikus

| Név               | Típus | Cél           |
| ----------------- | ----- | ------------- |
| router.lan        | A     | 192.168.11.1  |
| server.lan        | A     | 192.168.11.11 |
| gitlab.server.lan | CNAME | server.lan    |
| web.server.lan    | CNAME | server.lan    |

## DHCP

A DHCP szolgáltatás a 192.168.11.249-től a 192.168.11.200-ig oszt címeket a belső hálózatban.\
A 192.168.11.11-es cím le van foglalva a szerver számára.

| Interfész | Hálózat         | Tartomány                     | Átjáró       | DNS szerver  |
| --------- | --------------- | ----------------------------- | ------------ | ------------ |
| ether2    | 192.168.11.0/24 | 192.168.11.200-192.168.11.249 | 192.168.11.1 | 192.168.11.1 |

### Foglalások

| Cím           | MAC               | Megjegyzés     |
| ------------- | ----------------- | -------------- |
| 192.168.11.11 | 00:0C:29:74:F0:BA | Ubuntu szerver |

## Tűzfal

A router cím fordítást végez a belszó hálózat és a WireGuard hálózat számára az internet felé, e mellett a 443-as portját továbbítja a szerver számára.

### NAT

| Név       | Művelet    | Be interfész | Ki interfész |
| --------- | ---------- | ------------ | ------------ |
| LAN       | masquerade | ether2       | ether1       |
| WireGuard | masquerade | wg           | ether1       |

### Továbbított portok

| Forrás port | Cél cím       | Cél port |
| ----------- | ------------- | -------- |
| 443         | 192.168.11.11 | 443      |

## RouterOS Szkriptek

Az alábbi szkripteknek a futtatásával lehet a routert konfigurálni. A PowerShell telepítő szkriptek is ezeket használják.

- [Alap beállítások](../blob/main/config/router/basic.rsc)
- [DNS szerver](../blob/main/config/router/dns.rsc)
- [WireGuard VPN](../blob/main/config/router/wg.rsc)
- [Tűzfal szűrők](../blob/main/config/router/firewall.rsc)
