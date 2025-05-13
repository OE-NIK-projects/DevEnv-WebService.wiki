**Ubuntu szerver verzió: 24.04.2 LTS**

## Szolgáltatások

A szerver konfigurálása és monitorozása lehetséges **SSH** vagy a telepített **Webmin** webes felület segítségével, de ezek csak a belső hálózatból érhetők el. A belső hálózat számára a szerver **Gitea** verziókezelőt biztosít, ahol a csapatok kódot tárolhatnak és kezelhetnek, egy **WebApp** (**Bun**) szolgáltatást futtat, ami egy egyszerű webes alkalmazás, és a **Webmin** felületet, ahol a szerver kezelhető. Mindezeket egy **Nginx** fordított proxy-n keresztül lehet elérni, ami a forgalmat a megfelelő helyre irányítja. Van még két időzített adatmentő szkript is, ami naponta menti a Gitea és WebApp adatait, hogy ne vesszen el semmi.

## Tűzfal szabályok

A tűzfal arra szolgál, hogy a lehető legkevesebb portot nyissuk meg, így csökkentve a szerver sebezhetőségét, hiszen csak belső hálózaton használjuk. Csak a szükséges portok vannak nyitva: az **SSH** a 22-es porton, hogy távolról elérjük a szervert, a 80-as port az **HTTP**-hez, ami átirányít a 443-as **HTTPS** portra az Nginx miatt. Minden mást, például a nem használt portokat, mint a 21-es FTP vagy a 23-as Telnet, blokkolunk, hogy biztonságban legyen a szerver. A kimenő forgalom is korlátozva van, csak azt engedjük, ami a frissítésekhez vagy a Docker működéséhez kell. Emellett a tűzfal naplózza az eseményeket, hogy követni tudjuk, mi történik.

## Használati esetek

A szerver a fejlesztőcsapat munkáját támogatja. Például a Gitea-ban a fejlesztők létrehozhatnak repókat, ahol a kódjukat tárolják, és csapatokat alakíthatnak, hogy közösen dolgozzanak a projekteken, például a Frontend és Backend fejlesztők külön szervezetekben. Az SSH-n keresztül egy rendszergazda bármikor beléphet, hogy frissítse a szervert vagy ellenőrizze a logokat. A Webmin felületen keresztül könnyedén kezelhetik a szerver beállításait, például új csomagokat telepíthetnek, ha kell. Ha valami elromlik, a napi backupból vissza tudják állítani a Gitea adatait, így nem vész el a munkájuk.
