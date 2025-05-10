# Boilerplate Kft. Hálózati és Szolgáltatási Infrastruktúra Projekt

**Készítette**:
- Szabó Benedek
- Szidor Patrik
- Törőcsik Ádám

Ez a rendszer terv a Boilerplate Kft. néhány fős szoftverfejlesztő vállalat számára készült.
A vállalat jelenleg nagyban függ külső szolgáltatóktól és saját belső rendszert szeretne.
A verzió kezelő rendszert és a weboldalt saját maga akarja szolgáltatni.
Ezek mellet egyszerűbbé és biztonságosabbá szeretné tenni a távoli munkát.

# Tervezés

A tervezés folyamán több lehetséges technológiát is felmértünk és összevetettünk.
Ennek az eredménye és a végső választások megtekinthetőek [**itt**](Szolgáltatások-összehasolnítása).

### Távoli elérés

A fejlesztők és rendszergazdák számára egy [WireGuard](https://www.wireguard.com/) VPN szolgáltatás lesz telepítve az iroda álltal használt [MikroTik](https://mikrotik.com/) forgalomirányítóra.
A rendszer gazda aki hozzáféréssel rendelkezik a forgalomirányítóhoz fog felelni a kulcsok létrehozásért és kiosztásáért.

### Verzió kezelő rendszer és weboldal

A hálóztaba egy [Ubuntu](https://ubuntu.com/) linux szerver lesz telepítve ami a szolgáltatásokat konténerizálva fogja kiszolgálni.
A verzió kezelő rendszer szerepét a [Gitea](https://about.gitea.com/) fogja betölteni és a weboldal kiszolgálásárt a [Bun](https://bun.sh/) fog feleni.
Ez a két szolgáltatás egy [nginx](https://nginx.org/) fordított proxyn fog keresztül menni, ami a formaglom titkosítástát fogja végezni.

## Logikai topológia

![lnt.png](./img/lnt.png)

# Kivitelezés

> [!IMPORTANT]
> A kivitelezéshez **VMWare Workstation 17.6**-ot használtunk. Korábbi VMWare verziók használata inkompatibilitásokhoz vezethet!
>
> A VMWare Player nem rendelkezik minden szükséges funkciókkal!

A projekt összeállításhoz szükséges szkriptek és konfigurációs fájlok elérhetőek [**itt**](..).

Fájlok beszerzése **git** használatával:
```
git clone https://github.com/OE-NIK-projects/DevEnv-WebService.git
```

A projekt egyes részei más szoftvereket is igényelnelek a konfiguráló szkriptek futtatásához és telepített eszközök eléréséhez. Ezek fel lesznek tűntetve az adott oldalak tetején.

## Virtuális hálózatok

### VMWare virtuális interfészek

| Név    | Típus     | Külső kapcsolat | Gazda kapcsolat | DHCP | Hálózat         |
| ------ | --------- | --------------- | --------------- | ---- | --------------- |
| vmnet1 | host-only |                 | vmnet1          | nem  | 192.168.10.0/23 |
| vnmet8 | NAT       | NAT             | vnmet8          | igen | 10.0.0.0/24     |

A virtuális hálózatok beállításának menete megtekinthető [**itt**](Virtuális-Hálózatok).

## Virtuális gépek

### MikroTik Cloud Hosted Router

- [**Specifikáció**](MikroTik-CHR-Specifikációja)
- [**Konfiguráció**](MikroTik-CHR-Konfigurációja)
- [**Telepítés**](MikroTik-CHR-Telepítése)
- [**Tesztelés**](MikroTik-CHR-Tesztelése)

### Ubuntu szerver

- [**Specifikáció**](Ubuntu-Szerver-Specifikációja)
- [**Konfiguráció**](Ubuntu-Szerver-Konfigurációja)
- [**Telepítés**](Ubuntu-Szerver-Telepítése)
- [**Tesztelés**](Ubuntu-Szolgáltatások-Tesztelése)

### Linux Mint kliens

- [**Összefoglaló**](Linux-Mint)
- [**Telepítés**](Linux-Mint-Telepítése)
- [**Tesztelés**](Linux-Mint-Tesztelése)

### Windows kliens

- [**Összefoglaló**](Windows-11-Pro)
- [**Telepítés**](Windows-11-Pro-Telepítése)
- [**Tesztelés**](Windows-11-Pro-Tesztelése)
