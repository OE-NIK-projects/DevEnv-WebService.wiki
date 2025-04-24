## Előkövetelmények

- [OpenSSH](https://www.openssh.com/)
- [PowerShell 7+](https://github.com/PowerShell/PowerShell/)
- VMWare Workstation
- [MikroTik CHR](./MikroTik-CHR-Telepítése) sikeres telepítése és tesztelése

## 1. Ubuntu Server 24 LTS VMWare-be

<details><summary><b>Telepítés lépései</b></summary>

1. Töltsük le a legfrissebb Ubuntu Server 24.04.2 LTS `.iso` fájlt az [Ubuntu weboldaláról](https://ubuntu.com/download/server)

   [[/img/ubuntu-server/installation/1-2/01.jpg]]

2. **Új Virtuális Gép Indítása**

   - Nyissuk meg a VMware Workstation Pro 17 alkalmazást, és válasszuk a `File > New Virtual Machine` menüpontot, vagy kattintsunk a **"Create a New Virtual Machine"** gombra. Ez elindítja a **"New Virtual Machine Wizard"** varázslót.

3. **Konfiguráció Típusának Kiválasztása**

   - A varázsló első lépésében válasszuk a **Typical (recommended)** opciót a gyorsabb beállítás érdekében. Ez a Boilerplate Kft. egyszerű infrastruktúrájához megfelelő választás.

     [[/img/ubuntu-server/installation/1-2/02.jpg]]

   - Kattintsunk a `Next` gombra.

4. **Virtuális Gép Elnevezése és Helye**

   - Adjuk meg az `.iso` fájl elérési útvonalát:

     [[/img/ubuntu-server/installation/1-2/03.jpg]]

   - Kattintsunk a `Next` gombra.

   - **Virtual machine name**: `UbuntuServer`
   - **Location**: `C:\Users\User\Documents\Virtual Machines\UbuntuServer` (vagy más, általunk választott hely).
   - A helyszín később módosítható az `Edit > Preferences` menüben, ha szükséges.

     [[/img/ubuntu-server/installation/1-2/04.jpg]]

   - Kattintsunk a `Next` gombra.

5. **Lemezkapacitás Beállítása**

   Állítsuk be a virtuális gép merevlemezének kapacitását:

   - **Maximum disk size (GB)**: `50 GB` (a Boilerplate Kft. szerverének elegendő, figyelembe véve a GitLab és Docker konténerek tárhelyigényét).
   - **Disk allocation**: Válasszuk a **Split virtual disk into multiple files** opciót. Ez megkönnyíti a virtuális gép mozgatását, bár nagy lemezek esetén kissé csökkentheti a teljesítményt.

     [[/img/ubuntu-server/installation/1-2/05.jpg]]

   - Kattintsunk a `Next` gombra.

6. **Összegzés és Testreszabás**

   A **"Ready to Create Virtual Machine"** képernyőn ellenőrizzük a beállításokat:

   - **Name**: `UbuntuServer`
   - **Location**: `C:\Users\User\Documents\Virtual Machines\UbuntuServer`
   - **Version**: `Workstation 17.5 or later`
   - **Operating System**: `Ubuntu 64-bit`
   - **Hard Disk**: `50 GB, Split`
   - **Memory**: `4096 MB`
   - **Network Adapter**: `Custom (VMnet8)`
   - **Other Devices**: 2 CPU cores, CD/DVD, USB Controller, Sound Card

     [[/img/ubuntu-server/installation/1-2/06.jpg]]

   Ha szükséges, kattintsunk a **Customize Hardware...** gombra a részletes konfigurációhoz, különben ugorjunk a **7. lépésre**.

7. **Virtuális Gép Létrehozása**

   Kattintsunk a `Finish` gombra a virtuális gép létrehozásához. A VMware automatikusan elindítja a gépet, és megkezdheti az Ubuntu Server telepítését az ISO fájlból.

## 2. Virtuális Gép Hardverkonfigurációja

> [!NOTE]
> A virtuális gép a következőkkel is elfut:  
> 1-4 mag  
> 2-4 GB memória  
> 20-50 GB tárhely  
> Viszont a dokumentációban az ajánlott maximális mennyiség szerepel.

A Boilerplate Kft. projektjének megfelelően a virtuális gép hardverét a következőképpen kell konfigurálni a **"Customize Hardware"** ablakban:

1. **Memória Beállítása**

   - **Memory for this virtual machine**: `4096 MB` (4 GB). Ez elegendő az Ubuntu Server 24 LTS, a Docker konténerek (GitLab, Nginx, webszolgáltatások) és a kis fejlesztőcsapat igényeinek kielégítésére.
   - A VMware ajánlása szerint a memória ne lépje túl a hoszt gép kapacitásának felét, hogy elkerüljük a teljesítményproblémákat.

     [[/img/ubuntu-server/installation/1-2/07.jpg]]

2. **Processzor Beállítása**

   - **Number of processors**: `4`
   - **Number of cores per processor**: `1`
   - **Total processor cores**: `4`
   - **Virtualization Engine**: Amennyiben szükséges jelöljük be a **"Virtualize Intel VT-x/EPT or AMD-V/RVI"** opciót a jobb teljesítmény érdekében. Ez lehetővé teszi a virtualizált környezetben futó Docker konténerek hatékonyabb kezelését.

     [[/img/ubuntu-server/installation/1-2/08.jpg]]

3. **Hálózati Adapter Beállítása**

   - **Network connection**: Válasszuk a **Custom: Specific virtual network** opciót.
   - **VMnet**: `VMnet8 (NAT)`
   - Ez biztosítja, hogy a virtuális gép a MikroTik router által forgalomirányított belső hálózaton keresztül kommunikáljon `(192.168.11.0/24)`, és `NAT`-on keresztül férjen hozzá az internethez.

     [[/img/ubuntu-server/installation/1-2/09.jpg]]

   - Kattintsunk a `Close` gombra.

4. **Beállítások Mentése**
   A konfiguráció befejezése után kattintsunk a `Finish` gombra a **"Ready to Create Virtual Machine"** ablakban.

   [[/img/ubuntu-server/installation/1-2/10.jpg]]

## 3. Ubuntu Server 24 LTS telepítési folyamata VMWare-be

1. **GRUB Indítás és Kiválasztás**

   Miután a virtuális gép elindul, a `GRUB` menü jelenik meg.

   - Válasszuk ki a **Try or Install Ubuntu Server** opciót az Ubuntu Server telepítéséhez.

   - Nyomjuk meg az **Enter** billentyűt a kiválasztott opció elindításához.

     [[/img/ubuntu-server/installation/3/01.jpg]]

2. **Nyelv Beállítása**

   Válasszuk ki a telepítéshez használni kívánt nyelvet:

   - Használjuk a **fel** és **le** nyilakat a navigációhoz, és az **Enter** billentyűt a kiválasztáshoz.
   - Válasszuk az **English** (Angol) nyelvet.
   - Nyomjuk meg az **Enter** billentyűt.

     [[/img/ubuntu-server/installation/3/02.jpg]]

3. **Billentyűzetkiosztás Beállítása**

   Állítsuk be a billentyűzetkiosztást:

   - **Layout**: Válasszuk az **English (US)** opciót.
   - **Variant**: Válasszuk az **English (US)** opciót.
   - Kattintsunk a **Done** gombra.

     [[/img/ubuntu-server/installation/3/03.jpg]]

4. **Telepítési Típus Választása**

   > [!TIP]
   > Amennyiben a [MikroTik CHR](./MikroTik-CHR-Telepítése) telepítése és tesztelése sikeres, illetve az Ubuntu Server megkapta a megfelelő IP-címet (192.168.11.11) hagyjuk **DHCPv4**-en az interfészt és lépjünk tovább a 7. ponthoz.

   Válasszuk ki a telepítési típust:

   - Jelöljük be az **Ubuntu Server** opciót a teljes szervertelepítéshez.
   - Hagyjuk ki az **Ubuntu Server (Minimized)** opciót, ha nem minimalizált rendszert szeretnénk.
   - Az **Additional options** alatt az **Search for third-party drivers** opció opcionális.
   - Kattintsunk a **Done** gombra.

[[/img/ubuntu-server/installation/3/04.jpg]]

5. **Hálózati Konfiguráció - Interfész Kiválasztása**

   Konfiguráljuk a hálózati beállításokat:

   - Válasszuk ki az **ens33** interfészt a listából.
   - Kattintsunk a jobb oldali nyílra (**>**) az IPv4 konfiguráció szerkesztéséhez.

     [[/img/ubuntu-server/installation/3/05.jpg]]

6. **IPv4 Konfiguráció - Statikus Beállítás**

   Állítsuk be a statikus IP-címet az **ens33** interfészhez:

   - **IPv4 Method**: Válasszuk a **Manual** opciót.

     [[/img/ubuntu-server/installation/3/06.jpg]]

   - **Subnet**: `192.168.11.0/24`
   - **Address**: `192.168.11.11`
   - **Gateway**: `192.168.11.1`
   - **Name servers**: `192.168.11.1` (vesszővel elválasztva, ha több van)
   - Hagyjuk üresen a **Search domains** mezőt.
   - Kattintsunk a **Save** gombra.

     [[/img/ubuntu-server/installation/3/07.jpg]]

7. **Hálózati Konfiguráció - Visszaigazolás**

   Ellenőrizzük a hálózati beállításokat, majd kattintsunk a **Done** gombra a folytatáshoz.

   [[/img/ubuntu-server/installation/3/08.jpg]]

8. **Proxy Beállítása (Opcionális)**

   A telepítés során a rendszer kérheti a proxy konfigurációját:

   - Ha nincs proxy, hagyjuk üresen a **Proxy address** mezőt.
   - Kattintsunk a **Done** gombra a folytatáshoz.

     [[/img/ubuntu-server/installation/3/09.jpg]]

9. **Ubuntu Archívum Mirror Beállítása (Opcionális)**

   Állítsuk be az Ubuntu archívum mirrorját:

   - Ha alternatív tükrörre van szükségünk, akkor azt addjuk meg a **Mirror address** mezőben (pl. `http://archive.ubuntu.com/ubuntu/`).
   - A rendszer ellenőrzi a tükröt, ha sikeres, kattintsunk a **Done** gombra a folytatáshoz.

     [[/img/ubuntu-server/installation/3/10.jpg]]

10. **Tároló Konfiguráció - Alapértelmezett Beállítások**

    > [!TIP]
    > Amennyiben nem szeretnénk a jövőben törődni az **LVM** kiterjesztésével, vegyük le az `'x'` jelölést a `Set up this disk as an LVM group` gombról és ugorjunk a 13. ponthoz

    A tároló konfigurációját az alapértelmezett beállításokkal végezzük el:

    - Jelöljük be a **Use an entire disk** opciót a teljes lemez használatához.
    - Jelöljük be a **Set up this disk as an LVM group** opciót az LVM (Logical Volume Manager) használatához.
    - Az **Encrypt the LVM group with LUKS** opciót hagyjuk kikapcsolva, mivel a projekt nem igényel titkosítást.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      [[/img/ubuntu-server/installation/3/11.jpg]]

11. **Tároló Konfiguráció - Logikai Kötet Kiválasztása**

    Nyissuk meg szerkesztésre az `ubuntu-lv` kötetet:

    - Válasszuk ki az `ubuntu-lv` kötetet, majd nyomjuk meg az `Enter` gombot.
    - Válasszuk ki az `Edit` gombot, majd nyomjuk meg az `Enter` gombot.

      [[/img/ubuntu-server/installation/3/12.jpg]]

12. **Tároló Konfiguráció - Logikai Kötet Szerkesztése**

    Módosítsuk a logikai kötet beállításait:

    - **Name**: `ubuntu-lv`
    - **Size**: `47.996G` (maximális méret, mivel a teljes LVM kötetet használjuk).
    - **Format**: Válasszuk az **ext4** fájlrendszert.
    - **Mount**: `/` (gyökérkönyvtár).
    - Kattintsunk a **Save** gombra a mentéshez.

      [[/img/ubuntu-server/installation/3/13.jpg]]

13. **Tároló Konfiguráció - Összegzés**

    Ellenőrizzük a tároló konfiguráció összefoglalóját:

    - **File System Summary**:
      - `/`: `47.996G`, új ext4 LVM logikai kötet.
      - `/boot`: `2.000G`, új ext4 partíció.
    - **Used Devices**:
      - `ubuntu-vg`: LVM kötetcsoport, `47.996G` méretű.
      - `/dev/sda`: Helyi lemez, `50.000G` méretű, felosztva a `/boot` és `LVM` partíciókra.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      [[/img/ubuntu-server/installation/3/14.jpg]]

14. **Tároló Konfiguráció - Destruktív Művelet Megerősítése**

    A rendszer figyelmeztet a destruktív műveletre, amely adatvesztést okozhat:

    - Olvassuk el a figyelmeztetést: a folytatással a lemez formázása megkezdődik, és az adatok elvesznek.
    - Kattintsunk a **Continue** gombra a folytatáshoz.

      [[/img/ubuntu-server/installation/3/15.jpg]]

15. **Felhasználói Profil Beállítása**

    Állítsuk be a felhasználói profilt a rendszerhez való bejelentkezéshez:

    - **Your name**: `UbuntuServer`
    - **Your server’s name**: `ubuntu-server`
    - **Pick a username**: `ubuntu`
    - **Choose a password**: Adjunk meg egy erős jelszót (pl. `Password1!`).
    - **Confirm your password**: Ismételjük meg a jelszót a megerősítéshez.
    - Kattintsunk a **Done** gombra a folytatáshoz.

    [[/img/ubuntu-server/installation/3/16.jpg]]

16. **Ubuntu Pro Frissítési Beállítások**

    A rendszer felkínálja az Ubuntu Pro előfizetés aktiválását a bővített frissítések érdekében:

    - Válasszuk a **Skip for now** opciót, mivel a Boilerplate Kft. projektjében nincs szükség Ubuntu Pro előfizetésre.
    - Kattintsunk a **Continue** gombra a folytatáshoz.

      [[/img/ubuntu-server/installation/3/17.jpg]]

17. **SSH Beállítások Konfigurálása**

    A telepítés során lehetőség van az OpenSSH szerver telepítésére a távoli hozzáférés biztosítására:

    - Jelöljük be az **Install OpenSSH server** opciót a biztonságos távoli hozzáférés engedélyezéséhez.
    - Az **Import SSH key** lépést kihagyhatjuk, később egy szkript segítségével feltöltjük a kulcsunkat.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      [[/img/ubuntu-server/installation/3/18.jpg]]

18. **Szerver Snap-ek Kiválasztása**

    Válasszuk ki a telepítendő szerver snap-eket:

    - Jelöljük be a **docker** snap-et, mivel a Boilerplate Kft. projektjei Docker-alapúak.
    - Jelöljük be a **powershell** snap-et a PowerShell szkriptek futtatásához.
    - A többi snap (pl. `microk8s`, `nextcloud`, `kata-containers`) nem szükséges, így ezeket hagyjuk ki.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      [[/img/ubuntu-server/installation/3/19.jpg]]

19. **Telepítés Befejezése és Újraindítás**

    A telepítés befejezése után a rendszer összefoglalja a folyamatot:

    - A telepítési napló látható, amely tartalmazza az összes lépést (pl. `curtin extract`, `install packages`, `configure grub`).
    - Várjuk meg, amíg a telepítés teljesen befejeződik.
    - Kattintsunk a **Reboot Now** gombra a rendszer újraindításához.

      [[/img/ubuntu-server/installation/3/20.jpg]]

20. **ISO Lecsatlakoztatása**

    > [!NOTE]
    > VMWare Workstation esetén a leválasztás automatikus, nyomjunk egy Enter-t

    A telepítés befejezése után a rendszer megpróbálja lecsatlakoztatni az ISO-t, de hibaüzenet jelenhet meg:

    - A képernyőn a következő üzenet látható: **[FAILED] Failed unmounting cdrom.mount - /cdrom**.

      [[/img/ubuntu-server/installation/3/21.jpg]]

    Távolítsuk el a virtuális gépen a telepítési ISO-t

    - VMware Workstation jobb alsó sarkában jobb klikk a `CD/DVD`-re, majd nyomjunk rá a `Disconnect` gombra.

      [[/img/ubuntu-server/installation/3/22.jpg]]

    - Nyomjuk meg az **Enter** billentyűt a folytatáshoz.

21. **Rendszer Indítása és SSH Kulcsok Ellenőrzése**

    A rendszer újraindulása után a boot folyamat során a Cloud-Init inicializálja a környezetet:

    - Ellenőrizzük a naplóüzeneteket, amelyek a snap csomagok (pl. `docker`, `powershell`) telepítését és indítását jelzik.
    - A képernyőn megjelenik az SSH host fingerprint és kulcsok listája (pl. `ECDSA`, `ED25519`, `RSA`).
    - Várjuk meg, amíg a rendszer teljesen elindul.

      [[/img/ubuntu-server/installation/3/23.jpg]]

</details>

## 2. Szükséges környezeti változók beállítása/módosítása a [values.ps1](../blob/main/scripts/server/gitea-scripts/values.ps1) fájlban

> [!NOTE]
> A `values.ps1`-ben lévő változókról bővebben: [Ubuntu Szolgáltatások Szkriptjei](./Ubuntu-Szolgáltatások-Szkriptjei)

**Példa konfiguráció**

```ps1
$Domains = @{
    Gitea = "git.boilerplate.lan"
    WebApp = "boilerplate.lan"
}

$EnvVars = @{
    #Gitea
    GITEA_CONTAINER_NAME                 = "gitea"
    GITEA____APP_NAME                    = "Boilerplate Kft."
    GITEA__database__DB_TYPE             = "sqlite3"
    GITEA__openid__ENABLE_OPENID_SIGNIN  = "false"
    GITEA__openid__ENABLE_OPENID_SIGNUP  = "false"
    GITEA__security__INSTALL_LOCK        = "true"
    GITEA__server__DOMAIN                = $Domains.Gitea
    GITEA__server__HTTP_PORT             = "3000"
    GITEA__server__ROOT_URL              = "https://$($Domains.Gitea)"
    GITEA__server__LANDING_PAGE          = "explore"
    GITEA__server__DISABLE_SSH           = "true"
    GITEA__server__START_SSH_SERVER      = "false"
    GITEA__service__DISABLE_REGISTRATION = "true"
    #Nginx
    NGINX_CONTAINER_NAME                 = "nginx"
    NGINX_HTTP_PORT                      = "80"
    NGINX_HTTPS_PORT                     = "443"
    CERTS_DIR                            = "../nginx/certs"
    #WebApp
    WEBAPP_CONTAINER_NAME                = "webapp"
    WEBAPP_PORT                          = "80"
    WEBAPP_DOMAIN                        = $Domains.WebApp
    WEBAPP_DEVMODE                       = "false"
}
```

## 3. A [Deploy-Gitea.ps1](../blob/main/scripts/server/Deploy-Gitea.ps1) szkript futtatása

### Szkript futtatása

```txt
./scripts/server/Deploy-Gitea.ps1
```

> [!NOTE]
> Az útvonalak a repo gyökeréhez képest vannak meghatározva.

<details><summary><b>Példa kimenet<b></summary>

> PowerShell 7.5.0  
> PS C:\Users\User\Documents\GitHub\DevEnv-WebService> .\scripts\server\Deploy-Gitea.ps1  
> ${ \color{lightblue} [Info] \space [Remote Access] }$  
> Enter remote username: ubuntu  
> Enter remote host (IP or hostname): 192.168.11.11  
> ${ \color{lightblue} [Info] \space Pinging \space 192.168.11.11... }$  
> ${ \color{lightgreen} [Success] \space Remote: \space ubuntu@192.168.11.11 }$  
> ${ \color{lightblue} [Info] \space [SSH \space Authentication] }$  
> Setup SSH key authentication? (Y/n): Y  
> ${ \color{lightblue} [Info] \space Uploading \space SSH \space key... }$  
> ubuntu@192.168.11.11's password:  
> ${ \color{lightgreen} [Success] \space SSH \space key \space uploaded }$  
> ${ \color{lightblue} [Info] \space Testing \space SSH... }$  
> ${ \color{lightgreen} [Success] \space SSH \space connection \space successful }$  
> ${ \color{lightblue} [Info] \space [Server \space Configuration] }$  
> ${ \color{lightblue} [Info] \space Configuring \space server... }$  
> ${ \color{purple} [Command] \space apt \space update \space -qq \space \&\& \space apt \space upgrade \space -y \space -qq }$  
> Password for sudo: \***\*\*\*\*\***  
> ${ \color{lightblue} [Info] \space Command \space output: \space [sudo] \space password \space for \space ubuntu: }$  
> WARNING apt does not have a stable CLI interface. Use with caution in scripts.
>
> 9 packages can be upgraded. Run 'apt list --upgradable' to see them.
>
> WARNING apt does not have a stable CLI interface. Use with caution in scripts.
>
> Get another security update through Ubuntu Pro with 'esm-apps' enabled:  
> docker.io  
> Learn more about Ubuntu Pro at https://ubuntu.com/pro  
> The following upgrades have been deferred due to phasing:  
> libnetplan1 netplan-generator netplan.io python3-netplan  
> ubuntu-drivers-common  
> The following packages will be upgraded:  
> libarchive13t64 openssh-client openssh-server openssh-sftp-server  
> 4 upgraded, 0 newly installed, 0 to remove and 5 not upgraded.  
> 4 standard LTS security updates  
> debconf: unable to initialize frontend: Dialog  
> debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)  
> debconf: falling back to frontend: Readline  
> debconf: unable to initialize frontend: Readline  
> debconf: (This frontend requires a controlling tty.)  
> debconf: falling back to frontend: Teletype  
> dpkg-preconfigure: unable to re-open stdin:  
> Need to get 1,834 kB of archives.  
> After this operation, 0 B of additional disk space will be used.  
> (Reading database ...  
> (Reading database ... 5%  
> ...  
> (Reading database ... 100%  
> (Reading database ... 87259 files and directories currently installed.)  
> Preparing to unpack .../openssh-sftp-server_1%3a9.6p1-3ubuntu13.11_amd64.deb ...  
> Unpacking openssh-sftp-server (1:9.6p1-3ubuntu13.11) over (1:9.6p1-3ubuntu13.9) ...  
> Preparing to unpack .../openssh-server_1%3a9.6p1-3ubuntu13.11_amd64.deb ...  
> Unpacking openssh-server (1:9.6p1-3ubuntu13.11) over (1:9.6p1-3ubuntu13.9) ...  
> Preparing to unpack .../openssh-client_1%3a9.6p1-3ubuntu13.11_amd64.deb ...  
> Unpacking openssh-client (1:9.6p1-3ubuntu13.11) over (1:9.6p1-3ubuntu13.9) ...  
> Preparing to unpack .../libarchive13t64_3.7.2-2ubuntu0.4_amd64.deb ...  
> Unpacking libarchive13t64:amd64 (3.7.2-2ubuntu0.4) over (3.7.2-2ubuntu0.3) ...  
> Setting up openssh-client (1:9.6p1-3ubuntu13.11) ...  
> Setting up libarchive13t64:amd64 (3.7.2-2ubuntu0.4) ...  
> Setting up openssh-sftp-server (1:9.6p1-3ubuntu13.11) ...  
> Setting up openssh-server (1:9.6p1-3ubuntu13.11) ...  
> debconf: unable to initialize frontend: Dialog  
> debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)  
> debconf: falling back to frontend: Readline  
> debconf: unable to initialize frontend: Readline  
> debconf: (This frontend requires a controlling tty.)  
> debconf: falling back to frontend: Teletype  
> Processing triggers for ufw (0.36.2-6) ...  
> Processing triggers for man-db (2.12.0-4build2) ...  
> Processing triggers for libc-bin (2.39-0ubuntu8.4) ...  
> debconf: unable to initialize frontend: Dialog  
> debconf: (Dialog frontend will not work on a dumb terminal, an emacs shell buffer, or without a controlling terminal.)  
> debconf: falling back to frontend: Readline  
> debconf: unable to initialize frontend: Readline  
> debconf: (This frontend requires a controlling tty.)  
> debconf: falling back to frontend: Teletype  
> Running kernel seems to be up-to-date.
>
> No services need to be restarted.
>
> No containers need to be restarted.
>
> User sessions running outdated binaries:  
> ubuntu @ session #8: sshd[2423]
>
> No VM guests are running outdated hypervisor (qemu) binaries on this host.  
> ${ \color{lightgreen} [Success] \space Server \space updated }$  
> ${ \color{purple} [Command] \space apt \space purge \space -y \space docker-compose }$  
> ${ \color{lightblue} [Info] \space Command \space output: \space [sudo] \space password \space for \space ubuntu: }$  
> WARNING apt does not have a stable CLI interface. Use with caution in scripts.
>
> Reading package lists...  
> Building dependency tree...  
> Reading state information...  
> Package 'docker-compose' is not installed, so not removed  
> 0 upgraded, 0 newly installed, 0 to remove and 5 not upgraded.  
> ${ \color{lightgreen} [Success] \space Docker \space Compose \space V1 \space purged }$  
> ${ \color{purple} [Command] \space apt \space install \space -yqq \space docker \space docker-compose-v2 }$  
> ${ \color{lightblue} [Info] \space Command \space output: \space [sudo] \space password \space for \space ubuntu: }$  
> WARNING apt does not have a stable CLI interface. Use with caution in scripts.
>
> docker-compose-v2 is already the newest version (2.27.1+ds1-0ubuntu1~24.04.1).  
> 0 upgraded, 0 newly installed, 0 to remove and 5 not upgraded.  
> ${ \color{lightgreen} [Success] \space Docker \space and \space Docker \space Compose \space V2 \space installed }$  
> ${ \color{purple} [Command] \space apt \space autoremove \space -y }$  
> ${ \color{lightblue} [Info] \space Command \space output: \space [sudo] \space password \space for \space ubuntu: }$  
> WARNING apt does not have a stable CLI interface. Use with caution in scripts.
>
> Reading package lists...  
> Building dependency tree...  
> Reading state information...  
> 0 upgraded, 0 newly installed, 0 to remove and 5 not upgraded.  
> ${ \color{lightgreen} [Success] \space Unused \space packages \space removed }$  
> ${ \color{purple} [Command] \space groupadd \space -f \space docker \space \&\& \space usermod \space -aG \space docker,sudo \space ubuntu }$  
> ${ \color{lightblue} [Info] \space Command \space output: \space [sudo] \space password \space for \space ubuntu: }$  
> ${ \color{lightgreen} [Success] \space User \space groups \space configured }$  
> ${ \color{lightblue} [Info] \space [Gitea \space Configuration] }$  
> ${ \color{lightblue} [Info] \space Creating \space Gitea \space directories \space on \space remote \space server... }$  
> ${ \color{lightgreen} [Success] \space Gitea \space directories \space created }$  
> ${ \color{lightblue} [Info] \space Creating \space Nginx \space certificates \space directory \space on \space remote \space server... }$  
> ${ \color{lightgreen} [Success] \space Nginx \space certificates \space directory \space created }$  
> ${ \color{lightblue} [Info] \space Uploading \space gitea-scripts \space to \space remote \space server... }$  
> ${ \color{lightgreen} [Success] \space gitea-scripts \space uploaded }$  
> ${ \color{lightblue} [Info] \space Setting \space executable \space permissions \space for \space setup.ps1 \space on \space remote \space server... }$  
> ${ \color{lightgreen} [Success] \space Executable \space permissions \space set \space for \space setup.ps1 }$  
> ${ \color{lightblue} [Info] \space Uploading \space docker-compose.yml \space to \space remote \space server... }$  
> ${ \color{lightgreen} [Success] \space docker-compose.yml \space uploaded }$  
> ${ \color{lightblue} [Info] \space Uploading \space certificates \space to \space remote \space server... }$  
> ${ \color{lightgreen} [Success] \space Certificates \space uploaded }$  
> ${ \color{lightblue} [Info] \space Uploading \space webapp \space to \space remote \space server... }$  
> ${ \color{lightgreen} [Success] \space Webapp \space uploaded }$  
> ${ \color{lightblue} [Info] \space Running \space setup.ps1 \space interactively \space on \space remote \space server... }$  
> ${ \color{purple} [Command] \space cd \space ~/services \space \&\& \space ./gitea-scripts/setup.ps1 }$  
> ${ \color{lightblue} [Info] \space Starting \space certificate \space installation \space process... }$  
> ${ \color{lightblue} [Info] \space Using \space path: \space /home/ubuntu/services/gitea-scripts/../nginx/certs }$  
> ${ \color{lightblue} [Info] \space Processing \space input: \space /home/ubuntu/services/gitea-scripts/../nginx/certs... }$  
> ${ \color{lightblue} [Info] \space Checking \space for \space certificate \space file: \space /home/ubuntu/services/gitea-scripts/../nginx/certs/rca.crt... }$  
> ${ \color{lightgreen} [Success] \space Found \space certificate \space file: \space /home/ubuntu/services/gitea-scripts/../nginx/certs/rca.crt }$  
> ${ \color{lightblue} [Info] \space Copying \space /home/ubuntu/services/gitea-scripts/../nginx/certs/rca.crt \space to \space /usr/local/share/ca-certificates/rca.crt... }$  
> [sudo] password for ubuntu:  
> ${ \color{lightblue} [Info] \space Updating \space CA \space certificates \space store... }$  
> Updating certificates in /etc/ssl/certs...  
> 0 added, 0 removed; done.  
> Running hooks in /etc/ca-certificates/update.d...  
> done.  
> ${ \color{lightblue} [Info] \space Certificate \space installation \space process \space completed. }$
>
> ${ \color{lightblue} [Info] \space Starting \space nginx.conf \space generation \space process... }$  
> ${ \color{lightblue} [Info] \space Using \space target \space directory: \space /home/ubuntu/services/gitea-scripts/../nginx }$  
> ${ \color{red} [Error] \space Directory \space already \space exists: \space /home/ubuntu/services/gitea-scripts/../nginx/logs }$  
> ${ \color{lightgreen} [Success] \space Generated \space nginx.conf \space at: \space /home/ubuntu/services/gitea-scripts/../nginx/nginx.conf }$  
> ${ \color{lightblue} [Info] \space nginx.conf \space generation \space process \space completed. }$
>
> ${ \color{lightblue} [Info] \space Starting \space .env \space file \space generation \space process... }$  
> ${ \color{lightblue} [Info] \space Using \space target \space directory: \space /home/ubuntu/services/gitea-scripts/.. }$  
> ${ \color{lightblue} [Info] \space Directory \space already \space exists: \space /home/ubuntu/services/gitea-scripts/.. }$  
> ${ \color{lightgreen} [Success] \space Generated \space .env \space file \space at: \space /home/ubuntu/services/gitea-scripts/../.env }$  
> ${ \color{lightblue} [Info] \space .env \space file \space generation \space process \space completed. }$
>
> ${ \color{lightblue} [Info] \space Creating \space Gitea \space directory \space structure... }$  
> ${ \color{red} [Error] \space Directory \space already \space exists: \space /home/ubuntu/services/gitea-scripts/../gitea }$  
> ${ \color{red} [Error] \space Directory \space already \space exists: \space /home/ubuntu/services/gitea-scripts/../gitea/config }$  
> ${ \color{red} [Error] \space Directory \space already \space exists: \space /home/ubuntu/services/gitea-scripts/../gitea/data }$  
> ${ \color{lightgreen} [Success] \space Gitea \space directory \space structure \space created \space successfully. }$
>
> ${ \color{lightblue} [Info] \space Starting \space /home/ubuntu/services/gitea-scripts/../docker-compose.yml }$  
> [+] Running 3/3  
> ✔ Container webapp > Started 0.9s  
> ✔ Container gitea > Started 0.9s  
> ✔ Container nginx > Started 1.5s  
> ${ \color{lightblue} [Info] \space Starting \space Gitea \space admin \space user \space creation \space process \space in \space 5s... }$  
> ${ \color{purple} [Command] \space Executing: \space docker \space compose \space exec \space gitea \space gitea \space admin \space user \space create \space --admin \space --username \space 'admin' \space --email \space 'admin@boilerplate.lan' \space --password \space 'admin' }$  
> ${ \color{lightgreen} [Success] \space Created \space user: \space admin \space (admin@boilerplate.lan) }$  
> ${ \color{lightblue} [Info] \space Gitea \space admin \space user \space creation \space process \space completed. }$
>
> ${ \color{lightblue} [Info] \space Starting \space Gitea \space user \space creation \space process \space in \space 5s... }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/admin/users }$  
> ${ \color{lightgreen} [Success] \space Created \space user: \space mezo.gyorgy \space (mezo.gyorgy@boilerplate.lan) }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/admin/users }$  
> ${ \color{lightgreen} [Success] \space Created \space user: \space toth.laci \space (toth.laci@boilerplate.lan) }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/admin/users }$  
> ${ \color{lightgreen} [Success] \space Created \space user: \space gabi.roli \space (gabi.roli@boilerplate.lan) }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/admin/users }$  
> ${ \color{lightgreen} [Success] \space Created \space user: \space jungle.diff \space (jungle.diff@boilerplate.lan) }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/admin/users }$  
> ${ \color{lightgreen} [Success] \space Created \space user: \space demeter.attila \space (demeter.attila@boilerplate.lan) }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/admin/users }$  
> ${ \color{lightgreen} [Success] \space Created \space user: \space benji.coleman \space (benji.coleman@boilerplate.lan) }$  
> ${ \color{lightblue} [Info] \space Gitea \space user \space creation \space process \space completed. }$
>
> ${ \color{lightblue} [Info] \space Starting \space Gitea \space organization \space creation \space process... }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/orgs }$  
> ${ \color{lightgreen} [Success] \space Created \space organization: \space Frontend }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/orgs }$  
> ${ \color{lightgreen} [Success] \space Created \space organization: \space Backend }$  
> ${ \color{lightblue} [Info] \space Gitea \space organization \space creation \space process \space completed. }$
>
> ${ \color{lightblue} [Info] \space Starting \space Gitea \space team \space creation \space process... }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Frontend/teams }$  
> ${ \color{lightgreen} [Success] \space Created \space team: \space developer \space in \space organization: \space Frontend }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Frontend/teams }$  
> ${ \color{lightgreen} [Success] \space Created \space team: \space reporter \space in \space organization: \space Frontend }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Backend/teams }$  
> ${ \color{lightgreen} [Success] \space Created \space team: \space developer \space in \space organization: \space Backend }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Backend/teams }$  
> ${ \color{lightgreen} [Success] \space Created \space team: \space reporter \space in \space organization: \space Backend }$  
> ${ \color{lightblue} [Info] \space Gitea \space team \space creation \space process \space completed. }$
>
> ${ \color{lightblue} [Info] \space Starting \space user \space assignment \space to \space teams \space process... }$  
> ${ \color{lightblue} [Info] \space Processing \space organization: \space Frontend }$  
> ${ \color{purple} [Command] \space Sending \space Get \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Frontend/teams }$  
> ${ \color{lightgreen} [Success] \space Found \space team \space 'reporter' \space in \space organization \space 'Frontend' \space with \space ID: \space 4 }$  
> ${ \color{purple} [Command] \space Sending \space Put \space request \space to \space https://git.boilerplate.lan/api/v1/teams/4/members/jungle.diff }$  
> ${ \color{lightgreen} [Success] \space Added \space user \space 'jungle.diff' \space to \space team \space ID \space 4 }$  
> ${ \color{purple} [Command] \space Sending \space Get \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Frontend/teams }$  
> ${ \color{lightgreen} [Success] \space Found \space team \space 'developer' \space in \space organization \space 'Frontend' \space with \space ID: \space 3 }$  
> ${ \color{purple} [Command] \space Sending \space Put \space request \space to \space https://git.boilerplate.lan/api/v1/teams/3/members/mezo.gyorgy }$  
> ${ \color{lightgreen} [Success] \space Added \space user \space 'mezo.gyorgy' \space to \space team \space ID \space 3 }$  
> ${ \color{purple} [Command] \space Sending \space Put \space request \space to \space https://git.boilerplate.lan/api/v1/teams/3/members/toth.laci }$  
> ${ \color{lightgreen} [Success] \space Added \space user \space 'toth.laci' \space to \space team \space ID \space 3 }$  
> ${ \color{purple} [Command] \space Sending \space Get \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Frontend/teams }$  
> ${ \color{lightgreen} [Success] \space Found \space team \space 'Owners' \space in \space organization \space 'Frontend' \space with \space ID: \space 1 }$  
> ${ \color{purple} [Command] \space Sending \space Put \space request \space to \space https://git.boilerplate.lan/api/v1/teams/1/members/benji.coleman }$  
> ${ \color{lightgreen} [Success] \space Added \space user \space 'benji.coleman' \space to \space team \space ID \space 1 }$  
> ${ \color{lightblue} [Info] \space Processing \space organization: \space Backend }$  
> ${ \color{purple} [Command] \space Sending \space Get \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Backend/teams }$  
> ${ \color{lightgreen} [Success] \space Found \space team \space 'reporter' \space in \space organization \space 'Backend' \space with \space ID: \space 6 }$  
> ${ \color{purple} [Command] \space Sending \space Put \space request \space to \space https://git.boilerplate.lan/api/v1/teams/6/members/jungle.diff }$  
> ${ \color{lightgreen} [Success] \space Added \space user \space 'jungle.diff' \space to \space team \space ID \space 6 }$  
> ${ \color{purple} [Command] \space Sending \space Get \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Backend/teams }$  
> ${ \color{lightgreen} [Success] \space Found \space team \space 'developer' \space in \space organization \space 'Backend' \space with \space ID: \space 5 }$  
> ${ \color{purple} [Command] \space Sending \space Put \space request \space to \space https://git.boilerplate.lan/api/v1/teams/5/members/gabi.roli }$  
> ${ \color{lightgreen} [Success] \space Added \space user \space 'gabi.roli' \space to \space team \space ID \space 5 }$  
> ${ \color{purple} [Command] \space Sending \space Put \space request \space to \space https://git.boilerplate.lan/api/v1/teams/5/members/demeter.attila }$  
> ${ \color{lightgreen} [Success] \space Added \space user \space 'demeter.attila' \space to \space team \space ID \space 5 }$  
> ${ \color{purple} [Command] \space Sending \space Get \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Backend/teams }$  
> ${ \color{lightgreen} [Success] \space Found \space team \space 'Owners' \space in \space organization \space 'Backend' \space with \space ID: \space 2 }$  
> ${ \color{purple} [Command] \space Sending \space Put \space request \space to \space https://git.boilerplate.lan/api/v1/teams/2/members/benji.coleman }$  
> ${ \color{lightgreen} [Success] \space Added \space user \space 'benji.coleman' \space to \space team \space ID \space 2 }$  
> ${ \color{lightblue} [Info] \space User \space assignment \space to \space teams \space process \space completed. }$
>
> ${ \color{lightblue} [Info] \space Starting \space repository \space creation \space process... }$  
> ${ \color{lightblue} [Info] \space Creating \space repository \space 'Frontend-Repo' \space for \space organization: \space Frontend }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Frontend/repos }$  
> ${ \color{lightgreen} [Success] \space Created \space repository \space 'Frontend-Repo' \space in \space organization \space 'Frontend' }$  
> ${ \color{lightblue} [Info] \space Creating \space repository \space 'Backend-Repo' \space for \space organization: \space Backend }$  
> ${ \color{purple} [Command] \space Sending \space Post \space request \space to \space https://git.boilerplate.lan/api/v1/orgs/Backend/repos }$  
> ${ \color{lightgreen} [Success] \space Created \space repository \space 'Backend-Repo' \space in \space organization \space 'Backend' }$  
> ${ \color{lightblue} [Info] \space Repository \space creation \space process \space completed. }$
>
> Connection to 10.0.0.134 closed.  
> ${ \color{lightblue} [Info] \space [Access \space Information] }$  
> ${ \color{lightblue} [Info] \space Web: \space https://boilerplate.lan }$  
> ${ \color{lightblue} [Info] \space Web: \space https://web.boilerplate.lan }$  
> ${ \color{lightblue} [Info] \space Gitea: \space https://git.boilerplate.lan }$  
> ${ \color{lightblue} [Info] \space Gitea \space admin \space web: \space https://git.boilerplate.lan/user/login?redirect\_to=\%2explore\%2frepos }$  
> ${ \color{lightblue} [Info] \space Username: \space admin }$  
> ${ \color{lightblue} [Info] \space Password: \space admin }$  
> ${ \color{yellow} [Warning] \space Change \space admin \space credentials \space ASAP! }$  
> ${ \color{lightgreen} [Success] \space Deployment \space completed. }$  
> PS C:\Users\User\Documents\GitHub\DevEnv-WebService>

</details>
