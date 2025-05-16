## Előkövetelmények

- [OpenSSH](https://www.openssh.com/)
- [PowerShell 7+](https://github.com/PowerShell/PowerShell/)
- VMWare Workstation

> [!IMPORTANT]
> A [**forgalomirányító sikeres telepítése**](MikroTik-CHR-Telepítése) szükséges a továbbiakhoz!

## 1. Ubuntu Server 24 LTS VMWare-be

<details><summary><b>Telepítés lépései</b></summary>

1. Töltsük le a legfrissebb Ubuntu Server 24.04.2 LTS `.iso` fájlt az [Ubuntu weboldaláról](https://ubuntu.com/download/server)

   ![01.jpg](./img/ubuntu-server/01.jpg)

2. **Új Virtuális Gép Indítása**

   - Nyissuk meg a VMware Workstation Pro 17 alkalmazást, és válasszuk a `File > New Virtual Machine` menüpontot, vagy kattintsunk a **"Create a New Virtual Machine"** gombra. Ez elindítja a **"New Virtual Machine Wizard"** varázslót.

3. **Konfiguráció Típusának Kiválasztása**

   - A varázsló első lépésében válasszuk a **Typical (recommended)** opciót a gyorsabb beállítás érdekében. Ez a Boilerplate Kft. egyszerű infrastruktúrájához megfelelő választás.

     ![02.jpg](./img/ubuntu-server/02.jpg)

   - Kattintsunk a `Next` gombra.

4. **Virtuális Gép Elnevezése és Helye**

   - Adjuk meg az `.iso` fájl elérési útvonalát:

     ![03.jpg](./img/ubuntu-server/03.jpg)

   - Kattintsunk a `Next` gombra.

   - **Virtual machine name**: `UbuntuServer`
   - **Location**: `C:\Users\User\Documents\Virtual Machines\UbuntuServer` (vagy más, általunk választott hely).
   - A helyszín később módosítható az `Edit > Preferences` menüben, ha szükséges.

     ![04.jpg](./img/ubuntu-server/04.jpg)

   - Kattintsunk a `Next` gombra.

5. **Lemezkapacitás Beállítása**

   Állítsuk be a virtuális gép merevlemezének kapacitását:

   - **Maximum disk size (GB)**: `50 GB` (a Boilerplate Kft. szerverének elegendő, figyelembe véve a Gitea és Docker konténerek tárhelyigényét).
   - **Disk allocation**: Válasszuk a **Split virtual disk into multiple files** opciót. Ez megkönnyíti a virtuális gép mozgatását, bár nagy lemezek esetén kissé csökkentheti a teljesítményt.

     ![05.jpg](./img/ubuntu-server/05.jpg)

   - Kattintsunk a `Next` gombra.

6. **Összegzés és Testreszabás**

   A **"Ready to Create Virtual Machine"** képernyőn ellenőrizzük a beállításokat:

   - **Name**: `UbuntuServer`
   - **Location**: `C:\Users\User\Documents\Virtual Machines\UbuntuServer`
   - **Version**: `Workstation 17.5 or later`
   - **Operating System**: `Ubuntu 64-bit`
   - **Hard Disk**: `50 GB, Split`
   - **Memory**: `4096 MB`
   - **Network Adapter**: `Custom (VMnet1)`
   - **Other Devices**: 2 CPU cores, CD/DVD, USB Controller, Sound Card

     ![06.jpg](./img/ubuntu-server/06.jpg)

   Ha szükséges, kattintsunk a **Customize Hardware...** gombra a részletes konfigurációhoz, különben ugorjunk a **7. lépésre**.

7. **Virtuális Gép Létrehozása**

   Kattintsunk a `Finish` gombra a virtuális gép létrehozásához. A VMware automatikusan elindítja a gépet, és megkezdheti az Ubuntu Server telepítését az ISO fájlból.

## 2. Virtuális Gép Hardverkonfigurációja

> A virtuális gép a következőkkel is elfut:\
> 1-4 mag\
> 2-4 GB memória\
> 20-50 GB tárhely\
> Viszont a dokumentációban az ajánlott maximális mennyiség szerepel.

A Boilerplate Kft. projektjének megfelelően a virtuális gép hardverét a következőképpen kell konfigurálni a **"Customize Hardware"** ablakban:

1. **Memória Beállítása**

   - **Memory for this virtual machine**: `4096 MB` (4 GB). Ez elegendő az Ubuntu Server 24 LTS, a Docker konténerek (Gitea, Nginx, webszolgáltatások) és a kis fejlesztőcsapat igényeinek kielégítésére.
   - A VMware ajánlása szerint a memória ne lépje túl a hoszt gép kapacitásának felét, hogy elkerüljük a teljesítményproblémákat.

     ![07.jpg](./img/ubuntu-server/07.jpg)

2. **Processzor Beállítása**

   - **Number of processors**: `4`
   - **Number of cores per processor**: `1`
   - **Total processor cores**: `4`
   - **Virtualization Engine**: Amennyiben szükséges jelöljük be a **"Virtualize Intel VT-x/EPT or AMD-V/RVI"** opciót a jobb teljesítmény érdekében. Ez lehetővé teszi a virtualizált környezetben futó Docker konténerek hatékonyabb kezelését.

     ![08.jpg](./img/ubuntu-server/08.jpg)

3. **Hálózati Adapter Beállítása**

   - **Network connection**: Válasszuk a **Custom: Specific virtual network** opciót.
   - **VMnet**: `VMnet1`
   - Ez biztosítja, hogy a virtuális gép a MikroTik router által forgalomirányított belső hálózaton keresztül kommunikáljon `(192.168.11.0/24)`, és `NAT`-on keresztül férjen hozzá az internethez.

     ![09.jpg](./img/ubuntu-server/09.jpg)

   - Kattintsunk az `Advanced` gombra.
   - Állítsuk be a MAC Címet: `00:00:00:00:11:11`

     ![99.jpg](./img/ubuntu-server/99.jpg)

   - Kattintsunk az `OK`, majd a `Close` gombra.

4. **Beállítások Mentése**
   A konfiguráció befejezése után kattintsunk a `Finish` gombra a **"Ready to Create Virtual Machine"** ablakban.

   ![10.jpg](./img/ubuntu-server/10.jpg)

## 3. Ubuntu Server 24 LTS telepítési folyamata VMWare-be

1. **GRUB Indítás és Kiválasztás**

   Miután a virtuális gép elindul, a `GRUB` menü jelenik meg.

   - Válasszuk ki a **Try or Install Ubuntu Server** opciót az Ubuntu Server telepítéséhez.

   - Nyomjuk meg az **Enter** billentyűt a kiválasztott opció elindításához.

     ![11.jpg](./img/ubuntu-server/11.jpg)

2. **Nyelv Beállítása**

   Válasszuk ki a telepítéshez használni kívánt nyelvet:

   - Használjuk a **fel** és **le** nyilakat a navigációhoz, és az **Enter** billentyűt a kiválasztáshoz.
   - Válasszuk az **English** (Angol) nyelvet.
   - Nyomjuk meg az **Enter** billentyűt.

     ![12.jpg](./img/ubuntu-server/12.jpg)

3. **Billentyűzetkiosztás Beállítása**

   Állítsuk be a billentyűzetkiosztást:

   - **Layout**: Válasszuk az **English (US)** opciót.
   - **Variant**: Válasszuk az **English (US)** opciót.
   - Kattintsunk a **Done** gombra.

     ![13.jpg](./img/ubuntu-server/13.jpg)

4. **Telepítési Típus Választása**

   Válasszuk ki a telepítési típust:

   - Jelöljük be az **Ubuntu Server** opciót a teljes szervertelepítéshez.
   - Hagyjuk ki az **Ubuntu Server (Minimized)** opciót, ha nem minimalizált rendszert szeretnénk.
   - Az **Additional options** alatt az **Search for third-party drivers** opció opcionális.
   - Kattintsunk a **Done** gombra.

     ![14.jpg](./img/ubuntu-server/14.jpg)

5. **Hálózati Konfiguráció - Interfész Kiválasztása**

   > Amennyiben a [MikroTik CHR](./MikroTik-CHR-Telepítése) telepítése és tesztelése sikeres, illetve az Ubuntu Server megkapta a megfelelő IP-címet (192.168.11.11) hagyjuk **DHCPv4**-en az interfészt és lépjünk tovább a 7. ponthoz.

   Konfiguráljuk a hálózati beállításokat:

   - Válasszuk ki az **ens33** interfészt a listából.
   - Kattintsunk a jobb oldali nyílra (**>**) az IPv4 konfiguráció szerkesztéséhez.

     ![15.jpg](./img/ubuntu-server/15.jpg)

6. **IPv4 Konfiguráció - Statikus Beállítás**

   Állítsuk be a statikus IP-címet az **ens33** interfészhez:

   - **IPv4 Method**: Válasszuk a **Manual** opciót.

     ![16.jpg](./img/ubuntu-server/16.jpg)

   - **Subnet**: `192.168.11.0/24`
   - **Address**: `192.168.11.11`
   - **Gateway**: `192.168.11.1`
   - **Name servers**: `192.168.11.1` (vesszővel elválasztva, ha több van)
   - Hagyjuk üresen a **Search domains** mezőt.
   - Kattintsunk a **Save** gombra.

     ![17.jpg](./img/ubuntu-server/17.jpg)

7. **Hálózati Konfiguráció - Visszaigazolás**

   Ellenőrizzük a hálózati beállításokat, majd kattintsunk a **Done** gombra a folytatáshoz.

   ![18.jpg](./img/ubuntu-server/18.jpg)

8. **Proxy Beállítása (Opcionális)**

   A telepítés során a rendszer kérheti a proxy konfigurációját:

   - Ha nincs proxy, hagyjuk üresen a **Proxy address** mezőt.
   - Kattintsunk a **Done** gombra a folytatáshoz.

     ![19.jpg](./img/ubuntu-server/19.jpg)

9. **Ubuntu Archívum Mirror Beállítása (Opcionális)**

   Állítsuk be az Ubuntu archívum mirrorját:

   - Ha alternatív tükrörre van szükségünk, akkor azt addjuk meg a **Mirror address** mezőben (pl. `http://archive.ubuntu.com/ubuntu/`).
   - A rendszer ellenőrzi a tükröt, ha sikeres, kattintsunk a **Done** gombra a folytatáshoz.

     ![20.jpg](./img/ubuntu-server/20.jpg)

10. **Tároló Konfiguráció - Alapértelmezett Beállítások**

    > Amennyiben nem szeretnénk a jövőben törődni az **LVM** kiterjesztésével, vegyük le az `'x'` jelölést a `Set up this disk as an LVM group` gombról és ugorjunk a 13. ponthoz

    A tároló konfigurációját az alapértelmezett beállításokkal végezzük el:

    - Jelöljük be a **Use an entire disk** opciót a teljes lemez használatához.
    - Jelöljük be a **Set up this disk as an LVM group** opciót az LVM (Logical Volume Manager) használatához.
    - Az **Encrypt the LVM group with LUKS** opciót hagyjuk kikapcsolva, mivel a projekt nem igényel titkosítást.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      ![21.jpg](./img/ubuntu-server/21.jpg)

11. **Tároló Konfiguráció - Logikai Kötet Kiválasztása**

    Nyissuk meg szerkesztésre az `ubuntu-lv` kötetet:

    - Válasszuk ki az `ubuntu-lv` kötetet, majd nyomjuk meg az `Enter` gombot.
    - Válasszuk ki az `Edit` gombot, majd nyomjuk meg az `Enter` gombot.

      ![22.jpg](./img/ubuntu-server/22.jpg)

12. **Tároló Konfiguráció - Logikai Kötet Szerkesztése**

    Módosítsuk a logikai kötet beállításait:

    - **Name**: `ubuntu-lv`
    - **Size**: `47.996G` (maximális méret, mivel a teljes LVM kötetet használjuk).
    - **Format**: Válasszuk az **ext4** fájlrendszert.
    - **Mount**: `/` (gyökérkönyvtár).
    - Kattintsunk a **Save** gombra a mentéshez.

      ![23.jpg](./img/ubuntu-server/23.jpg)

13. **Tároló Konfiguráció - Összegzés**

    Ellenőrizzük a tároló konfiguráció összefoglalóját:

    - **File System Summary**:
      - `/`: `47.996G`, új ext4 LVM logikai kötet.
      - `/boot`: `2.000G`, új ext4 partíció.
    - **Used Devices**:
      - `ubuntu-vg`: LVM kötetcsoport, `47.996G` méretű.
      - `/dev/sda`: Helyi lemez, `50.000G` méretű, felosztva a `/boot` és `LVM` partíciókra.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      ![24.jpg](./img/ubuntu-server/24.jpg)

14. **Tároló Konfiguráció - Destruktív Művelet Megerősítése**

    A rendszer figyelmeztet a destruktív műveletre, amely adatvesztést okozhat:

    - Olvassuk el a figyelmeztetést: a folytatással a lemez formázása megkezdődik, és az adatok elvesznek.
    - Kattintsunk a **Continue** gombra a folytatáshoz.

      ![25.jpg](./img/ubuntu-server/25.jpg)

15. **Felhasználói Profil Beállítása**

    Állítsuk be a felhasználói profilt a rendszerhez való bejelentkezéshez:

    - **Your name**: `UbuntuServer`
    - **Your server’s name**: `ubuntu-server`
    - **Pick a username**: `ubuntu`
    - **Choose a password**: Adjunk meg egy erős jelszót (pl. `Password1!`).
    - **Confirm your password**: Ismételjük meg a jelszót a megerősítéshez.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      ![26.jpg](./img/ubuntu-server/26.jpg)

16. **Ubuntu Pro Frissítési Beállítások**

    A rendszer felkínálja az Ubuntu Pro előfizetés aktiválását a bővített frissítések érdekében:

    - Válasszuk a **Skip for now** opciót, mivel a Boilerplate Kft. projektjében nincs szükség Ubuntu Pro előfizetésre.
    - Kattintsunk a **Continue** gombra a folytatáshoz.

      ![27.jpg](./img/ubuntu-server/27.jpg)

17. **SSH Beállítások Konfigurálása**

    A telepítés során lehetőség van az OpenSSH szerver telepítésére a távoli hozzáférés biztosítására:

    - Jelöljük be az **Install OpenSSH server** opciót a biztonságos távoli hozzáférés engedélyezéséhez.
    - Az **Import SSH key** lépést kihagyhatjuk, később egy szkript segítségével feltöltjük a kulcsunkat.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      ![28.jpg](./img/ubuntu-server/28.jpg)

18. **Szerver Snap-ek Kiválasztása**

    Válasszuk ki a telepítendő szerver snap-eket:

    - Jelöljük be a **docker** snap-et, mivel a Boilerplate Kft. projektjei Docker-alapúak.
    - Jelöljük be a **powershell** snap-et a PowerShell szkriptek futtatásához.
    - A többi snap (pl. `microk8s`, `nextcloud`, `kata-containers`) nem szükséges, így ezeket hagyjuk ki.
    - Kattintsunk a **Done** gombra a folytatáshoz.

      ![29.jpg](./img/ubuntu-server/29.jpg)

19. **Telepítés Befejezése és Újraindítás**

    A telepítés befejezése után a rendszer összefoglalja a folyamatot:

    - A telepítési napló látható, amely tartalmazza az összes lépést (pl. `curtin extract`, `install packages`, `configure grub`).
    - Várjuk meg, amíg a telepítés teljesen befejeződik.
    - Kattintsunk a **Reboot Now** gombra a rendszer újraindításához.

      ![30.jpg](./img/ubuntu-server/30.jpg)

20. **ISO Lecsatlakoztatása**

    > VMWare Workstation esetén a leválasztás automatikus, nyomjunk egy Enter-t

    A telepítés befejezése után a rendszer megpróbálja lecsatlakoztatni az ISO-t, de hibaüzenet jelenhet meg:

    - A képernyőn a következő üzenet látható: **[FAILED] Failed unmounting cdrom.mount - /cdrom**.

      ![31.jpg](./img/ubuntu-server/31.jpg)

    Távolítsuk el a virtuális gépen a telepítési ISO-t

    - VMware Workstation jobb alsó sarkában jobb klikk a `CD/DVD`-re, majd nyomjunk rá a `Disconnect` gombra.

      ![32.jpg](./img/ubuntu-server/32.jpg)

    - Nyomjuk meg az **Enter** billentyűt a folytatáshoz.

21. **Rendszer Indítása és SSH Kulcsok Ellenőrzése**

    A rendszer újraindulása után a boot folyamat során a Cloud-Init inicializálja a környezetet:

    - Ellenőrizzük a naplóüzeneteket, amelyek a snap csomagok (pl. `docker`, `powershell`) telepítését és indítását jelzik.
    - A képernyőn megjelenik az SSH host fingerprint és kulcsok listája (pl. `ECDSA`, `ED25519`, `RSA`).
    - Várjuk meg, amíg a rendszer teljesen elindul.

      ![33.jpg](./img/ubuntu-server/33.jpg)

</details>

## 2. Szükséges környezeti változók beállítása/módosítása a [values.ps1](../blob/main/scripts/server/gitea-scripts/values.ps1) fájlban

> [!NOTE]
> A `values.ps1`-ben lévő változókról bővebben: [Ubuntu Szolgáltatások Szkriptjei](./Ubuntu-Szolgáltatások-Szkriptjei)

<details><summary><b>Példa konfiguráció<b></summary>

```ps1
[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Debug')]
$Debug = @{
    EnableJsonBodyLogging      = $false
    EnableNginxConfFileLogging = $false
    EnableDotEnvFileLogging    = $false
}

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Domains')]
$Domains = @{
    Gitea  = "git.boilerplate.lan"
    WebApp = "boilerplate.lan"
    Webmin = "webmin.boilerplate.lan"
}

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Config')]
$Config = @{
    RemoteUser   = $null
    RemoteHost   = $null
    HomeDir      = $env:HOME ?? $env:USERPROFILE
    SSHKeySize   = 4096
    DockerDir    = "~/docker"
    ServerDomain = $Domains.WebApp
}

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'EnvVars')]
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
    #Webmin
    WEBMIN_DOMAIN                        = $Domains.Webmin
    WEBMIN_PORT                          = "10000"
}

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Api')]
$Api = @{
    BaseUrl = "$($EnvVars.GITEA__server__ROOT_URL)/api/v1"
}

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'TimeoutInSeconds')]
$TimeoutInSeconds = 5

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Admins')]
$Admins = @(
    @{
        Username = "admin";
        Email    = "admin@boilerplate.lan";
        Password = "admin";
    }
)

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Users')]
$Users = @(
    @{
        Full_Name = "Mező György";
        Username  = "mezo.gyorgy";
        Email     = "mezo.gyorgy@boilerplate.lan";
        Password  = "Password1!";
    }
    @{
        Full_Name = "Tóth Laci";
        Username  = "toth.laci";
        Email     = "toth.laci@boilerplate.lan";
        Password  = "Password1!";
    }
    @{
        Full_Name = "Gábor Roland";
        Username  = "gabi.roli";
        Email     = "gabi.roli@boilerplate.lan";
        Password  = "Password1!";
    }
    @{
        Full_Name = "Jungle Diff";
        Username  = "jungle.diff";
        Email     = "jungle.diff@boilerplate.lan";
        Password  = "Password1!";
    }
    @{
        Full_Name = "Demeter Attila"
        Username  = "demeter.attila";
        Email     = "demeter.attila@boilerplate.lan";
        Password  = "Password1!";
    }
    @{
        Full_Name = "Benji Coleman";
        Username  = "benji.coleman";
        Email     = "benji.coleman@boilerplate.lan";
        Password  = "Password1!";
    }
)

#Groups
[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Organizations')]
$Organizations = @(
    @{
        Username                      = "Frontend";
        Description                   = "Frontendesek";
        Repo_admin_change_team_access = $true;
    }
    @{
        Username                      = "Backend";
        Description                   = "Backendesek";
        Repo_admin_change_team_access = $true;
    }
)

#Roles
[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Teams')]
$Teams = @(
    @{
        name                      = "developer"
        description               = "Developers with write access to code and pull requests"
        can_create_org_repo       = $true
        includes_all_repositories = $true
        permission                = "write"
        units                     = @(
            "repo.actions",
            "repo.code",
            "repo.issues",
            "repo.ext_issues",
            "repo.wiki",
            "repo.ext_wiki",
            "repo.pulls",
            "repo.releases",
            "repo.projects",
            "repo.ext_wiki"
        )
        units_map                 = @{
            "repo.actions"    = "write"
            "repo.packages"   = "write"
            "repo.code"       = "write"
            "repo.issues"     = "write"
            "repo.ext_issues" = "none"
            "repo.wiki"       = "write"
            "repo.pulls"      = "write"
            "repo.releases"   = "write"
            "repo.projects"   = "write"
            "repo.ext_wiki"   = "none"
        }
    }
    @{
        name                      = "reporter"
        description               = "Reporters with read access and issue reporting capabilities"
        can_create_org_repo       = $false
        includes_all_repositories = $true
        permission                = "read"
        units                     = @(
            "repo.actions",
            "repo.code",
            "repo.issues",
            "repo.ext_issues",
            "repo.wiki",
            "repo.ext_wiki",
            "repo.pulls",
            "repo.releases",
            "repo.projects",
            "repo.ext_wiki"
        )
        units_map                 = @{
            "repo.actions"    = "none"
            "repo.packages"   = "none"
            "repo.code"       = "read"
            "repo.issues"     = "write"
            "repo.ext_issues" = "none"
            "repo.wiki"       = "read"
            "repo.pulls"      = "read"
            "repo.releases"   = "read"
            "repo.projects"   = "read"
            "repo.ext_wiki"   = "none"
        }
    }
)

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'TeamAssignments')]
$TeamAssignments = @{
    "Frontend" = @{
        "Owners"    = @("benji.coleman")
        "developer" = @("mezo.gyorgy", "toth.laci")
        "reporter"  = @("jungle.diff")
    }
    "Backend"  = @{
        "Owners"    = @("benji.coleman")
        "developer" = @("gabi.roli", "demeter.attila")
        "reporter"  = @("jungle.diff")
    }
}

[Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUseDeclaredVarsMoreThanAssignments', 'Repositories')]
$Repositories = @(
    @{
        OrganizationUsername = "Frontend"
        Name                 = "Frontend-Repo"
        Description          = "Main repository for Frontend"
        Private              = $false
        AutoInit             = $true
        Gitignore            = "Node,VisualStudioCode,VisualStudio,JetBrains,Linux,macOS,Windows"
        License              = "MIT"
        Readme               = "Default"
    }
    @{
        OrganizationUsername = "Backend"
        Name                 = "Backend-Repo"
        Description          = "Main repository for Backend"
        Private              = $false
        AutoInit             = $true
        Gitignore            = "Node,VisualStudioCode,VisualStudio,JetBrains,Linux,macOS,Windows"
        License              = "MIT"
        Readme               = "Default"
    }
)
```

</details>


## 3. A [Deploy-Gitea.ps1](../blob/main/scripts/server/Deploy-Gitea.ps1) szkript futtatása

### Szkript futtatása

```txt
./scripts/server/Deploy-Gitea.ps1
```

> [!NOTE]
> Az útvonalak a repo gyökeréhez képest vannak meghatározva.

<details><summary><b>Példa kimenet<b></summary>

![34.jpg](./img/ubuntu-server/34.jpg)
![35.jpg](./img/ubuntu-server/35.jpg)
![36.jpg](./img/ubuntu-server/36.jpg)
![37.jpg](./img/ubuntu-server/37.jpg)
![38.jpg](./img/ubuntu-server/38.jpg)
![39.jpg](./img/ubuntu-server/39.jpg)
![40.jpg](./img/ubuntu-server/40.jpg)
![41.jpg](./img/ubuntu-server/41.jpg)
![42.jpg](./img/ubuntu-server/42.jpg)
![43.jpg](./img/ubuntu-server/43.jpg)
![44.jpg](./img/ubuntu-server/44.jpg)
![45.jpg](./img/ubuntu-server/45.jpg)
![46.jpg](./img/ubuntu-server/46.jpg)

</details>
