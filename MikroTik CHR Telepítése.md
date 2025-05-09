**Hivatalos segédlet:**\
https://help.mikrotik.com/docs/spaces/ROS/pages/18350234/Cloud+Hosted+Router+CHR

## További szükséges szoftverek

- [OpenSSH](https://www.openssh.com/)
- [PowerShell 7+](https://github.com/PowerShell/PowerShell/)

## 1. MikroTik CHR vmdk fájl letöltése

Töltsük le a legfrissebb **7.18**-as Cloud Hosted Router **vmdk** lemezképet a [MikroTik weboldaláról](https://mikrotik.com/download) majd tömörítsük ki a zip archívumból a `.vmdk` fájlt egy tetszőleges helyre!

![00.png](./img/mikrotik/00.png)

## 2. VMWare Workstation 17 virtuális gép létrehozása

<details><summary><b>Lépések</b></summary>

1. Hozzunk létre egy új virtuális gépet és válasszuk ki a `Custom` telepítési módot! Ezt megtehetjük a `File`>`New Virtual Machine...` menüponttal!
![01.png](./img/mikrotik/01.png)

2. Az alapértelemezett beállítások megfelelnek, továbbléphetünk!
![02.png](./img/mikrotik/02.png)

3. Válasszuk ki azt, hogy majd később telepítünk operációs rendszert!
![03.png](./img/mikrotik/03.png)

4. Állítsuk be a vendég rendszer típusát `Linux`/`Other Linux 5.x kernel 64-bit`-re!
![04.png](./img/mikrotik/04.png)

5. Állítsunk be egy nevet az új virtuális gépnek!
![05.png](./img/mikrotik/05.png)

6. Állítsunk be egy processzor magot!
![06.png](./img/mikrotik/06.png)

7. Állítsunk be legalább 64 MB RAM-ot!
![07.png](./img/mikrotik/07.png)

8. A hálózati beállításokkal majd később foglalkozunk.
![08.png](./img/mikrotik/08.png)

9. Válasszuk az ajánlott opciót!
![09.png](./img/mikrotik/09.png)

10. Válasszuk az ajánlott opciót!
![10.png](./img/mikrotik/10.png)

11. Válasszuk ki, hogy egy már létező lemezt szeretnénk használni!
![11.png](./img/mikrotik/11.png)

12. Válasszuk ki a kitömörített `.vmdk` fájlt!
![12.png](./img/mikrotik/12.png)

13. Nyomjunk rá a `Customize Hardware...` gombra!
![13.png](./img/mikrotik/13.png)

14. Adjunk a virtuális géphez két hálózati interfészt. Az első a `vmnet8`-at, a második pedig a `vmnet1`-et használja!
![14.png](./img/mikrotik/14.png)

15. Zárjuk be ezt az ablakot és fejezzük be a virtuális gép létrehozását!
![15.png](./img/mikrotik/15.png)

16. Indítsuk el a virtuális gépet!
![16.png](./img/mikrotik/16.png)

</details>

## 3. Forgalomirányító konfigurálása

A letöltött repo-ban nyissuk meg a `scripts/router/values.ps1` fájlt és állítsuk be a szükséges változókat! Ha a létrehozott virtuális gép sikeresen a **10.0.0.128** címet kapta és a példa jelszó is megfelel akkor nincs ezzel teendő!

**Alap konfiguráció:**
```ps1
# A MikroTik forgalomirányító külső címe
$RouterExternalAddress = '10.0.0.128'

# A MikroTik forgalomirányító admin felhasználójának jelszava
$RouterPassword = 'lalilulelo'
```

> [!NOTE]
> Alap esetben a MikroTik forgalomirányító DHCP segítségével próbál címet választani a WAN interfészen. Ha megfelelően vannak beállítva a virtuális hálózatok és nem került még más virtuális gép bele, a forgalom irányító az első kiosztható címet fogja kapni ami a 10.0.0.128 lesz.

Ezt követően futtassuk le a [**scripts/router/setup.ps1**](../blob/main/scripts/router/setup.ps1) szkriptet! A szkript részletes használati útmutatója elérhető a [**scripts/router/README.md**](../blob/main/scripts/router) fájlban.

**Példa parancs:**
```
./scripts/router/setup.ps1 full
```

> [!NOTE]
> A példa feltételezi, hogy a jelenlegi mappa a repo gyökere.

<details><summary><b>Példa kimenet</b></summary>

> sh-5.2$ ./scripts/router/setup.ps1 full\
> ${ \color{yellow} Running \space copy-pubkey.ps1 }$\
> Public key: "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIKrqY8Ziuup5xgXUYU4qqdwO3sd+wuHRcxMZPzTDffzl user@example"\
> Connecting to 10.0.0.128:22\
> The authenticity of host '10.0.0.128 (10.0.0.128)' can't be established.\
> RSA key fingerprint is SHA256:LSAkNQfdjzVbRS40MsY5KDLaKbbtJPDO+UYWWIhfpW0.\
> This key is not known by any other names.\
> Are you sure you want to continue connecting (yes/no/[fingerprint])? yes\
> Warning: Permanently added '10.0.0.128' (RSA) to the list of known hosts.\
> Successfully added public key\
> ${ \color{yellow} Running \space set-password.ps1 }$\
> Connecting to 10.0.0.128:22\
> Successfully set admin password\
> ${ \color{yellow} Running \space copy-scripts.ps1 }$\
> Connecting to 10.0.0.128:22\
> sftp> put /repo/config/router/*.rsc\
> sftp> bye\
> Successfully upload RouterOS scripts\
> ${ \color{yellow} Running \space set-config.ps1 }$\
> Connecting to 10.0.0.128:22\
> Configuration backup saved\
> Loading basic.rsc\
> Script file loaded and executed successfully\
> Loading dns.rsc\
> Script file loaded and executed successfully\
> Loading firewall.rsc\
> Script file loaded and executed successfully\
> Loading wg.rsc\
> Script file loaded and executed successfully\
> Successfully run scripts

</details>

## 4. MikroTik CHR próbalicenc aktiválása (opcionális, de ajánlott)

MikroTik CHR eszközöknél lehetőség van 60 napos próbalicencek igénylésére. Ehhez egy **MikroTik fiók** szükséges!

> [!IMPORTANT]
> A router sebessége limitálva van az alap ingyenes licencel!
>
> Ha egy próbalicenc lejár 60 nap után az ezsköz többet nem fog frissítéseket kapni, de megőrzi a licenc szintjét és az álltala meghatározott maximum sebességet.

További információért tekintse meg a [MikroTik CHR dokumentációt](https://help.mikrotik.com/docs/spaces/ROS/pages/18350234/Cloud+Hosted+Router+CHR#CloudHostedRouter,CHR-Freelicenses)!
