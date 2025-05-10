**Hivatalos segédlet:**\
https://linuxmint-installation-guide.readthedocs.io/en/latest/index.html

## 1. Linux Mint 22 telepítő letöltése

Töltsük le a **Cinnamon** kiadást a [Linux Mint weboldaláról](https://www.linuxmint.com/download.php)!
![00.png](./img/mint/00.png)

## 2. VMWare Workstation 17 virtuális gép létrehozása

<details><summary><b>Lépések</b></summary>

1. Hozzunk létre egy új virtuális gépet és válasszuk ki a tipikus telepítési módot! Ezt megtehetjük a `File`>`New Virtual Machine...` menüponttal!
![01.png](./img/mint/01.png)

2. Válasszuk ki a letöltött **iso** fájlt!
![02.png](./img/mint/02.png)

3. Állítsuk be a vendég rendszer típusát `Linux`/`Ubuntu 64-bit`-re!
![03.png](./img/mint/03.png)

4. Nevezzük el a virtuális gépet és válasszuk ki a telepítés helyét!
![04.png](./img/mint/04.png)

5. Adjunk legalább 20 GB tárhelyet a virtuális gépnek!
![05.png](./img/mint/05.png)

6. Válasszuk ki a hardware személyre szabása opciót!
![06.png](./img/mint/06.png)

7. Állítsuk át a hálózati adaptert, hogy a `vmnet1`-et használja! Itt van lehetőségünk megváltoztatni a rendelkezésre álló memória mennyiségét és a processzor magok számát.
![07.png](./img/mint/07.png)

8. Pipáljuk be, hogy el szeretnénk indítani a virtuális gépet a konfigurálás befejeztével!
![08.png](./img/mint/08.png)

</details>

## 3. Linux Mint telepítése

> [!IMPORTANT]
> A [**forgalomirányító sikeres telepítése**](MikroTik-CHR-Telepítése) szükséges a továbbiakhoz!

<details><summary><b>Lépések</b></summary>

9. Indítsuk el a telepítő programot!
![09.png](./img/mint/09.png)

10. Válasszuk ki a kívánt rendszer nyelvet!
![10.png](./img/mint/10.png)

11. Válasszuk ki a kívánt billentyűzet kiosztást!
![11.png](./img/mint/11.png)

12. Pipáljuk be a multimédia codecek telepítését!
![12.png](./img/mint/12.png)

13. Hagyjuk alapértelmezetten a telepítés típusát és inditsuk el a telepítést!
![13.png](./img/mint/13.png)

14. Kattintsunk a tovább gombra!
![14.png](./img/mint/14.png)

15. Válasszuk ki az időzónát!
![15.png](./img/mint/15.png)

16. Hozzuk létre a felhasználói fiókot!
![16.png](./img/mint/16.png)

17. Várjuk meg míg befejeződik a telepítés!
![17.png](./img/mint/17.png)

18. Indítsuk újra a gépet!
![18.png](./img/mint/18.png)

19. Mikor kéri, vegyük ki a telepítőt, nyissuk meg a virtuális gép beállításait és távolítsuk el a CD/DVD meghajtót!
![19.png](./img/mint/19.png)

</details>

## 4. Linux Mint konfigurálása

> [!IMPORTANT]
> A [**szerver sikeres telepítése**](Ubuntu-Szerver-Telepítése) szükséges a továbbiakhoz!

Nyissunk meg egy terminál ablakot és futtassuk le az alábbi parancsot!

```
curl https://raw.githubusercontent.com/OE-NIK-projects/DevEnv-WebService/refs/heads/main/config/linux-client/config.sh | bash
```

![20.png](./img/mint/20.png)

Adjuk meg a telepítéskor választott jelszót!

![21.png](./img/mint/21.png)

Ha a parancs sikeresen lefutott a virtuális gép automatikusan újraindul.

![22.png](./img/mint/22.png)

Amennyiben ez nem történik meg, ellenőrizzük, hogy virtuális gépek és hálózatok helyesen vannak-e konfigurálva, majd futtassa a paracsot újra!
