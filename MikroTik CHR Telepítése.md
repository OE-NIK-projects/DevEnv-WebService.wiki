RouterOS verzió: 7.18

## Előkövetelmények

- [OpenSSH](https://www.openssh.com/)
- [PowerShell 7+](https://github.com/PowerShell/PowerShell/)

## 1. MikroTik CHR telepítése VMWare-be

> Hivatalos segédlet: https://help.mikrotik.com/docs/spaces/ROS/pages/18350234/Cloud+Hosted+Router+CHR

1. Töltsük le a legfrissebb 7.18-as Cloud Hosted Router **vmdk** lemezképet a [MikroTik weboldaláról](https://mikrotik.com/download) majd tömörítsük ki a zip archívumból a `.vmdk` fájlt egy tetszőleges helyre!<br><br>
[[/img/mikrotik/installation/01.png]]<br><br>

2. Hozzunk létre egy új virtuális gépet a VMWare-be! Ezt megtehetjük a `File`>`New Virtual Machine...` menüponttal.<br><br>

3. Válasszuk ki a `Custom` konfigurációt!
[[/img/mikrotik/installation/03.png]]

4. Az alapértelemezett beállítások megfelelnek, továbbléphetünk.
[[/img/mikrotik/installation/04.png]]

5. Válasszuk ki azt, hogy majd később telepítünk operációs rendszert!
[[/img/mikrotik/installation/05.png]]

6. Válasszuk ki az `Other`/`Other 64-bit` verziót!
[[/img/mikrotik/installation/06.png]]

7. Állítsunk be egy nevet az új virtuális gépnek!
[[/img/mikrotik/installation/07.png]]

8. Állítsunk be egy processzor magot.
[[/img/mikrotik/installation/08.png]]

9. Állítsunk be legalább 256 MB RAM-ot.
[[/img/mikrotik/installation/09.png]]

10. A hálózati beállításokkal majd később foglalkozunk.
[[/img/mikrotik/installation/10.png]]

11. Válasszuk az ajánlott opciót!
[[/img/mikrotik/installation/11.png]]

12. Válasszuk az ajánlott opciót!
[[/img/mikrotik/installation/12.png]]

13. Válasszuk ki, hogy egy már létező lemezt szeretnénk használni!
[[/img/mikrotik/installation/13.png]]

14. Válasszuk ki a kitömörített `.vmdk` fájlt!
[[/img/mikrotik/installation/14.png]]

15. Nyomjunk rá a `Customize Hardware...` gombra!
[[/img/mikrotik/installation/15.png]]

16. Adjunk a virtuális géphez két hálózati interfészt. Az első a `vmnet8`-at, a második pedig a `vmnet1`-et használja!
[[/img/mikrotik/installation/16.png]]

17. Zárjuk be ezt az ablakot és fejezzük be a virtuális gép létrehozását!

18. Indítsuk el a virtuális gépet!<br><br>
[[/img/mikrotik/installation/18.png]]<br><br>

## 2. Szükséges változókat beállítása a [values.ps1](../blob/main/scripts/router/values.ps1) fájlban

**Példa konfiguráció**

```ps1
# A MikroTik router admin felhasználó jelszava
$RouterPassword = 'lalilulelo'

# A MikroTik router külső címe
$RouterExternalAddress = '10.0.0.128'
```

> Alap esetben a MikroTik router DHCP segítségével próbál címet választani a WAN interfészen.

## 3. A [setup.ps1](../blob/main/scripts/router/setup.ps1) szkript futtatása

> Az útvonalak a repo gyökeréhez képest vannak meghatározva.

### Szkript instrukciók kiíratása

```sh
scripts/router/setup.ps1 Help
```

### Szkript futtatása

```sh
scripts/router/setup.ps1 Full
```

[[/img/mikrotik/installation/full.png]]

## 4. MikroTik CHR license aktiválása (opcionális, de ajánlott)

MikroTik CHR eszközöknél lehetőség van 60 napos próbalecenszek igénylésre. Ehhez egy MikroTik fiók szükséges!

> A router sebessége limitálva van license nélkül.

További információért keresse fel a [MikroTik dokumentációt](https://help.mikrotik.com/docs/spaces/ROS/pages/18350234/Cloud+Hosted+Router+CHR#CloudHostedRouter,CHR-Freelicenses).
