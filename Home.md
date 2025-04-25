# Boilerplate Kft. Hálózati és Szolgáltatási Infrastruktúra Projekt

A Boilerplate Kft. egy kis költségvetésű, webalkalmazás-fejlesztéssel és projektmenedzsmenttel foglalkozó vállalkozás. A cél egy költséghatékony, Docker-alapú infrastruktúra kialakítása, amely egyetlen Ubuntu 24.04 LTS szerveren fut, egy MikroTik routerrel biztosítja a hálózati funkcionalitást, valamint támogatja a belső hálózaton működő Windows és Linux klienseket, amelyeken a fejlesztéshez szükséges alkalmazások telepítve vannak.

### Készítette

- Szabó benedek
- Szidor Patrik
- Törőcsik Ádám

# Kivitelezés

A kivitelezéshez VMWare Workstation-t használtunk.

A használt szkriptek és konfigurációs fájlok elérhetőek [itt](..).

## Virtuális hálózatok

### VMWare virtuális interfészek

| Név    | Típus     | Külső kapcsolat | Gazda kapcsolat | DHCP | Hálózat         |
| ------ | --------- | --------------- | --------------- | ---- | --------------- |
| vmnet1 | host-only |                 | vmnet1          | nem  | 192.168.10.0/23 |
| vnmet8 | NAT       | NAT             | vnmet8          | igen | 10.0.0.0/24     |

[VMWare Workstation útmutató](Virtuális-Hálózatok)

## Virtuális gépek

### MikroTik Cloud Hosted Router

- [Specifikáció](MikroTik-CHR)
- [Telepítés](MikroTik-CHR-Telepítése)
- [Tesztelés](MikroTik-CHR-Tesztelése)

### Ubuntu szerver

- [Specifikáció](Ubuntu-Szerver)
- [Telepítés](Ubuntu-Szerver-Telepítése)
- [Tesztelés](Ubuntu-Szolgáltatások-Tesztelése)

### Ubuntu kliens

TODO

### Windows kliens

TODO
