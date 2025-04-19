## Előkövetelmények

- [OpenSSH](https://www.openssh.com/)
- [PowerShell 7+](https://github.com/PowerShell/PowerShell/)
- VMWare Workstation

## 1. MikroTik CHR telepítése VMWare-be

> [!TIP]
> Hivatalos segédlet: https://help.mikrotik.com/docs/spaces/ROS/pages/18350234/Cloud+Hosted+Router+CHR

<details><summary>Telepítés lépései</summary>

1. Töltsük le a legfrissebb **7.18**-as Cloud Hosted Router **vmdk** lemezképet a [MikroTik weboldaláról](https://mikrotik.com/download) majd tömörítsük ki a zip archívumból a `.vmdk` fájlt egy tetszőleges helyre!<br><br>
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

</details>

## 2. Szükséges változókat beállítása a [values.ps1](../blob/main/scripts/router/values.ps1) fájlban

**Példa konfiguráció**

```ps1
# A MikroTik forgalomirányító külső címe
$RouterExternalAddress = '10.0.0.128'

# A MikroTik forgalomirányító admin felhasználójának jelszava
$RouterPassword = 'lalilulelo'
```

> [!NOTE]
> Alap esetben a MikroTik router DHCP segítségével próbál címet választani a WAN interfészen. Ha megfelelően vannak beállítva a virtuális hálózatok az első kiosztott cím a `10.0.0.128` lesz.

## 3. A [setup.ps1](../blob/main/scripts/router/setup.ps1) szkript futtatása

### Szkript instrukciók kiíratása

```
./scripts/router/setup.ps1 help
```

### Szkript futtatása

```
./scripts/router/setup.ps1 full
```

> [!NOTE]
> Az útvonalak a repo gyökeréhez képest vannak meghatározva.

<details><summary>Példa kimenet</summary>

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

> [!CAUTION]
> A tűzfal szabályoknak köszönhetően a szkript sikeres futtatása után a router már csak a WireGuard VPN-en keresztül lesz kívülről elérhető!
>
> A szkript többszöri futtatása a VPN-en keresztül ugyan lehetséges, de nem ajánlott!

## 4. MikroTik CHR licenc aktiválása (opcionális, de ajánlott)

MikroTik CHR eszközöknél lehetőség van 60 napos megújítható próbalecenszek igénylésre. Ehhez egy MikroTik fiók szükséges!

> [!WARNING]
> A router sebessége limitálva van licenc nélkül!

További információért tekintse meg a [MikroTik dokumentációt](https://help.mikrotik.com/docs/spaces/ROS/pages/18350234/Cloud+Hosted+Router+CHR#CloudHostedRouter,CHR-Freelicenses).
