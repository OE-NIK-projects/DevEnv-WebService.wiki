A Boilerplate Kft. egy kis szoftverfejlesztő cég, amelynek nagyon kicsi a költségvetése, és előnyben részesíti az ingyenes és nyílt forráskódú megoldásokat. Az alábbiakban bemutatjuk a szerver szolgáltatások kiválasztását, figyelembe véve a költséghatékonyságot, funkcionalitást, könnyű használatot, valamint a közösségi támogatást. A szerver operációs rendszerként az Ubuntu lett a választás, a webalkalmazás pedig a Bun-t használja.

## Szolgáltatások és alternatívák

Az alábbi táblázatban összefoglaljuk a kiválasztott szolgáltatásokat, az alternatívákat, valamint azok előnyeit és hátrányait:

### Szerver Operációs Rendszer

#### Választás: Ubuntu

| Alternatíva    | Előnyök                           | Hátrányok                                           |
| -------------- | --------------------------------- | --------------------------------------------------- |
| Debian         | Stabil, nagy közösség             | Kevésbé felhasználóbarát, lassabb frissítési ciklus |
| RHEL           | Stabil, kereskedelmi felhasználás | Drága licenc                                        |
| Windows Server | Jó Microsoft integráció           | Nagyon drága licenc, nagy erőforrásigény            |

#### Miért az Ubuntu?

Az Ubuntu ingyenes, nyílt forráskódú, stabil és könnyen telepíthető, nagy közösséggel és gyors frissítési ciklussal rendelkezik, ami ideális egy kis cég számára.

### Reverse Proxy Szolgáltatás

#### Választás: Nginx

| Alternatíva        | Előnyök                           | Hátrányok                                       |
| ------------------ | --------------------------------- | ----------------------------------------------- |
| Apache HTTP Server | Érett, sok modul, jó dokumentáció | Erőforrás-igényesebb, bonyolultabb konfiguráció |
| Caddy              | Automatikus HTTPS, egyszerű       | Kevésbé érett, kisebb közösség                  |
| HAProxy            | Rugalmas terheléselosztás         | Komplex konfiguráció, manuális skálázás         |

#### Miért az Nginx?

Az Nginx könnyű, nagy teljesítményű, egyszerűen konfigurálható, és ingyenes, ami tökéletesen illik a Boilerplate Kft. igényeihez.

### Git Szolgáltatás

#### Választás: Gitea

| Alternatíva       | Előnyök                           | Hátrányok                                   |
| ----------------- | --------------------------------- | ------------------------------------------- |
| GitLab            | Funkciókban gazdag, nagy közösség | Nagy erőforrásigény, bonyolult karbartartás |
| GitHub Enterprise | Ismert felület, jó integrációk    | Drága licenc, külső szolgáltatás            |
| Bitbucket Server  | Atlassian integráció, ingyenes    | Nehezebb, mint a Gitea                      |

#### Miért a Gitea?

A Gitea egyszerű, könnyű, nyílt forráskódú és ingyenes, minden lényeges Git funkcióval, ideális kis csapatok számára.

### Webalkalmazás

#### Választás: Egyedi WebApp (Bun használatával)

| Alternatíva                       | Előnyök                      | Hátrányok                                 |
| --------------------------------- | ---------------------------- | ----------------------------------------- |
| CMS (pl. WordPress)               | Gyors telepítés, sok funkció | Nem testreszabható, biztonsági kockázatok |
| Keretrendszer (pl. Django, Flask) | Rugalmas, testreszabható     | Több fejlesztési idő, magas karbantartás  |

#### Miért a Bun?

A Bun egy modern, gyors JavaScript futtatókörnyezet, amely ingyenes és nyílt forráskódú. Az egyedi webalkalmazás teljes kontrollt biztosít, elkerülve a kész megoldások korlátait.

### Összegzés

A választott szolgáltatások – **Ubuntu**, **Nginx**, **Gitea** és **egyedi WebApp (Bun használatával)** – költséghatékonyak, nyílt forráskódúak, és megfelelnek a Boilerplate Kft. alacsony költségvetésének és preferenciáinak. Az Ubuntu stabilitást, az Nginx teljesítményt, a Gitea egyszerűséget, a Bun pedig rugalmasságot biztosít.

# Szolgáltatások összefoglaló táblázata

| Szolgáltatás típusa        | Választás           | Előnyök                              | Alternatívák                     |
| -------------------------- | ------------------- | ------------------------------------ | -------------------------------- |
| Szerver Operációs Rendszer | Ubuntu              | Ingyenes, stabil, nagy közösség      | Debian, CentOS, Windows Server   |
| Reverse Proxy Szolgáltatás | Nginx               | Könnyű, nagy teljesítményű, ingyenes | Apache, Caddy, HAProxy           |
| Git Szolgáltatás           | Gitea               | Egyszerű, nyílt forráskódú, ingyenes | GitLab, GitHub, Bitbucket        |
| Webalkalmazás              | Egyedi WebApp (Bun) | Gyors, testreszabható, ingyenes      | CMS (WordPress), Keretrendszerek |
