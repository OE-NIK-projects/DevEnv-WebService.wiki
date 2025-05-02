**RouterOS verzió: 7.18**

## Hálózatok

- **WAN**
- **LAN**
- **WireGuard**

> [!NOTE]
> A WireGuard hálózatnak a LAN és WAN hálózatokkal ellentétben nincs szüksége egy fizikai interfészre.

## Szolgáltatások

Az forgalomirányító konfigurálása és monitorozása lehetséges **SSH** vagy a beépített **WebFig** webes felület használatával. Ezek a szolgáltatások egy **WireGuard** VPN kapcsolaton keresztül érhetőek el. A belső hálózat számára az eszköz biztosít **DHCP** és **DNS** szolgáltatásokat is.

## Tűzfal szűrő szabályok és cím fordítás

A forgalomirányító tűzfala két feladatot lát el. Az egyik az SSH és WebFig szolgáltatások elérhetősgének korlátozása, hogy csak a VPN-en keresztül vagy a kazda eszközről legyenek elérhetőek. A másik, hogy cím fordítást végezzen a belső és a VPN hálózatból kimenő forgalom számára.

## Biztonság

Az forgalomirányító sikeres konfigurálás után csak egy VPN kapcsolaton keresztül érhető el vagy pedig a gazda eszközről. A VPN kulcsok generálásért és kiosztásáért a rendszergazda felel. A VPN-en keresztül elérhető a belső hálózat és a forgalomirányító SSH és WebFig szolgáltatásai. SSH elérés esetén az első konfiguráláskor meghatározott SSH kulcspár szükséges az autentikációhoz, a webes kezelőfelület estén pedig a szintén az első konfiguráláskor meghatározott admin felhasználó jelszava.

> [!NOTE]
> A egy valós hálózatban se a gazda eszköz, se az arra vontakozó szabályok nem léteznének.
