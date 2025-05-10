**RouterOS verzió: 7.18**

## Alap felhasználó

| Név   | Jelszó     |
| ----- | ---------- |
| admin | lalilulelo |

## Interfészek

| Név    | Cím          | CIDR |          |
| ------ | ------------ | ---- | -------- |
| ether1 | 10.0.0.128   | /24  | DHCP     |
| ether2 | 192.168.11.1 | /23  | Statikus |
| wg     | 172.16.0.1   | /24  | Statikus |

> [!NOTE]
> A LAN hálózati maszkja azért 255.255.254.0, hogy a gazda gép is csatlakozni tudjon a hálózathoz, de ne ütközzön virtuális interfésze a többi eszközzel.

## Szolgáltatások

A router elérhető SSH vagy a webes kezelőfelülete használatával WireGuard VPN-en keresztül.
A belső hálózat számára a router biztosít DHCP és DNS szolgáltatásokat.

| Név                          | Port | Protokoll | Engedélyezett hálózatok/címek  |
| ---------------------------- | ---- | --------- | ------------------------------ |
| SSH                          | 22   | TCP       | 172.16.0.0/24, 192.168.10.1    |
| DNS                          | 53   | TCP/UDP   | 172.16.0.0/24, 192.168.10.0/23 |
| DHCP                         | 67   | UDP       | 192.168.10.0/23                |
| WebFig (webes kezelőfelület) | 80   | TCP       | 172.16.0.0/24, 192.168.10.1    |
| WireGuard VPN                | 7172 | UDP       | 0.0.0.0/0                      |

> [!NOTE]
> A 192.168.10.1 című eszköz a virtuális gépeket futtató gazda.
> A VMWare Workstation minding a hálózat legelső címét osztja a gazda gépnek.

## DNS

A router DNS szervere a Google **8.8.8.8** DNS szerverét használja és statikus bejegyzésekkel is rendelkezik.

### Statikus

| Név                    | Típus | Cél             |
| ---------------------- | ----- | --------------- |
| boilerplate.lan        | A     | 192.168.11.11   |
| git.boilerplate.lan    | CNAME | boilerplate.lan |
| web.boilerplate.lan    | CNAME | boilerplate.lan |
| webmin.boilerplate.lan | CNAME | boilerplate.lan |

## DHCP

A DHCP szolgáltatás a **192.168.11.199**-től a **192.168.11.100**-ig oszt címeket a belső hálózatban.\
A **192.168.11.11**-es cím le van foglalva a szerver számára.

| Interfész | Hálózat         | Tartomány                     | Átjáró       | DNS szerver  |
| --------- | --------------- | ----------------------------- | ------------ | ------------ |
| ether2    | 192.168.10.0/23 | 192.168.11.100-192.168.11.199 | 192.168.11.1 | 192.168.11.1 |

### Foglalások

| Cím           | MAC               | Eszköz         |
| ------------- | ----------------- | -------------- |
| 192.168.11.11 | 00:00:00:00:11:11 | Ubuntu szerver |

> [!NOTE]
> A szerver nyugodtan átállíthatja a hálózati konfigurációját statikusra. Ez a foglalás a telepítés megkönnyítésére szolgál.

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

- [**Alap beállítások**](../blob/main/config/router/basic.rsc)
- [**DNS szerver**](../blob/main/config/router/dns.rsc)
- [**WireGuard VPN**](../blob/main/config/router/wg.rsc)
- [**Tűzfal szűrő szabályok**](../blob/main/config/router/firewall.rsc)
