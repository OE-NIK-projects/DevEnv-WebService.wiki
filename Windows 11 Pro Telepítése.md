**Hivatalos segédlet:**

<https://www.microsoft.com/en-us/windowsinsider/cleaninstall>

> [!IMPORTANT]
> A [**forgalomirányító sikeres telepítése**](MikroTik-CHR-Telepítése) szükséges a továbbiakhoz!

## 1. **ISO fájl letöltése**

<https://www.microsoft.com/en-us/software-download/windows11>

## 2. VMWare Workstation 17 virtuális gép létrehozása

<details><summary><b>Lépések</b></summary>

1. Hozzunk létre egy új virtuális gépet és válasszuk ki a tipikus telepítési módot! Ezt megtehetjük a `File`>`New Virtual Machine...` menüponttal!

   ![01.jpg](./img/win/01.jpg)

2. Válasszuk ki a letöltött **iso** fájlt!

   ![02.jpg](./img/win/02.jpg)

3. Nevezzük el a virtuális gépet és válasszuk ki a telepítés helyét!

   ![03.jpg](./img/win/03.jpg)

4. Adjunk meg/Generáljunk egy jelszót a virtuális gép titkosítására!

   ![04.jpg](./img/win/04.jpg)

5. Adjunk legalább 64 GB tárhelyet a virtuális gépnek!

   ![05.jpg](./img/win/05.jpg)

6. Válasszuk ki a hardware személyre szabása opciót!

   ![06.jpg](./img/win/06.jpg)

7. Állítsuk át a hálózati adaptert, hogy a `vmnet1`-et használja! Itt van lehetőségünk megváltoztatni a rendelkezésre álló memória mennyiségét és a processzor magok számát.

   ![07.jpg](./img/win/07.jpg)

8. Pipáljuk be, hogy el szeretnénk indítani a virtuális gépet a konfigurálás befejeztével!

   ![08.jpg](./img/win/08.jpg)

</details>

## 3. Windows 11 Pro telepítése

<details><summary><b>Lépések</b></summary>

9. Válasszuk ki a kívánt rendszer nyelvet, idő és pénznem formátumot!

   ![09.jpg](./img/win/09.jpg)

10. Válasszuk ki a kívánt billentyűzet kiosztást!

    ![10.jpg](./img/win/10.jpg)

11. Válasszuk ki a telepítés opciót és fogadjuk el, hogy törlődni fognak a fájlok!

    ![11.jpg](./img/win/11.jpg)

12. Válasszuk ki, hogy nincs termékkulcsunk!

    ![12.jpg](./img/win/12.jpg)

13. Válasszuk ki a Windows 11 Pro opciót!

    ![13.jpg](./img/win/13.jpg)

14. Fogadjuk el a licencfeltételeket!

    ![14.jpg](./img/win/14.jpg)

15. Válasszuk ki a megfelelő tárolót és haladjunk tovább!

    ![15.jpg](./img/win/15.jpg)

16. Nyomjunk a telepítés gombra!

    ![16.jpg](./img/win/16.jpg)

17. Várjuk meg a telepítést!

    > A telepítés huzamosabb ideig is eltarthat és a rendszer többször is újraindulhat!

    ![17.jpg](./img/win/17.jpg)

18. Válasszuk ki a megfelelő régiót!

    ![18.jpg](./img/win/18.jpg)

19. Válasszuk ki a megfelelő billentyű kiosztást!

    ![19.jpg](./img/win/19.jpg)

20. (Opcionális) Adjunk hozzá más kiosztásokat!

    ![20.jpg](./img/win/20.jpg)

21. Várjuk meg amíg újraindul a rendszer!

    ![21.jpg](./img/win/21.jpg)

22. Nevezzük el a gépet!

    ![22.jpg](./img/win/22.jpg)

23. Válasszuk ki, hogyan szeretnénk használni a gépet!

    ![23.jpg](./img/win/23.jpg)

24. Jelentkezzünk be egy microsoft fiókkal!

    > Van lehetőség lokális felhasználó létrehozására, de ezt a dokumentációban nem fedjük le.

    ![24.jpg](./img/win/24.jpg)

25. Utasítsuk el!

    ![25.jpg](./img/win/25.jpg)

26. Utasítsuk el!

    ![26.jpg](./img/win/26.jpg)

27. Utasítsuk el!

    ![27.jpg](./img/win/27.jpg)

28. Utasítsuk el!

    ![28.jpg](./img/win/28.jpg)

29. Utasítsuk el!

    ![29.jpg](./img/win/29.jpg)

30. Várjunk!

    ![30.jpg](./img/win/30.jpg)

</details>

## 4. Fejlesztői környezet telepítése

### Előkövetelmények

- [PowerShell](https://github.com/PowerShell/PowerShell)
- [WinGet](https://github.com/microsoft/winget-cli) (elérhető a Microsoft Store-ban az App Installer alkalmazáson keresztül)

<details><summary><b>Lépések</b></summary>

31. Indítsuk el a `PowerShell`-t rendszergazdaként!

    ![31.jpg](./img/win/31.jpg)

32. Engedélyezzük, hogy futhasson rendszergazdaként!

    ![32.jpg](./img/win/32.jpg)

33. A PowerShell végrehajtási házirendjének engedélyeznie kell a távoli szkriptek futtatását!

    ```ps1
    Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned
    ```

    ![33.jpg](./img/win/33.jpg)

34. Telepítsük a szükséges fejlesztői eszközöket a [távoli szkriptünk](../tree/main/scripts/client/Developer-Tools-Installer.ps1) segítségével!

    > Részletesebb információ a szkriptről és annak tesztreszabásáról bővebben [itt](../tree/main/scripts/client/).

    ```ps1
    irm https://raw.githubusercontent.com/OE-NIK-projects/DevEnv-WebService/refs/heads/main/scripts/client/Developer-Tools-Installer.ps1 | iex
    ```

    ![34.jpg](./img/win/34.jpg)

35. Várjuk meg az eszközök telepítését!

    <details><summary><b>Példa kimenet</b></summary>

    ![35.jpg](./img/win/35.jpg)
    ![36.jpg](./img/win/36.jpg)
    ![37.jpg](./img/win/37.jpg)
    ![38.jpg](./img/win/38.jpg)

    </details>

    <details><summary><b>Telepített eszközök</b></summary>

    - **Google Chrome**: Webböngésző
    - **Windows Terminal**: Modern terminál alkalmazás
    - **Visual Studio Code**: Kódszerkesztő
    - **Node.js**: JavaScript futtatókörnyezet
    - **Git**: Verziókezelő rendszer
    - **GitHub Desktop**: GitHub grafikus kliens
    - **VLC**: Médialejátszó
    - **Python 3.13**: Programozási nyelv
    - **Postman**: API tesztelő eszköz
    - **Docker Desktop**: Konténerizációs platform (újraindítást igényel)
    - **WSL2**: Windows alrendszer Linuxhoz (újraindítást igényel)

    </details>

    ![39.jpg](./img/win/39.jpg)

36. Indítsuk újra a rendszert, hogy életbe lépjenek a változások!

    ![40.jpg](./img/win/40.jpg)

</details>
