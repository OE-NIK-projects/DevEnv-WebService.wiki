A kliens gép célja egy könnyen kezelehtő Linux teszt környezet biztosítása a fejlesztők számára.

Az eszköz DHCP segítségével konfigurálja a hálózati interfészét.

## Létrehozott felhasználó

Név: `user`\
Jelszó: `just-let-me-in`

A felhasználó tagja a **sudo** csoportnak. Az alap **sudoers** szabály vannak érvényben.

> [!NOTE]
> Alap sudoers szabály a **sudo** csoportra: `ALL=(ALL:ALL) ALL`\
> A szabály lehetővé teszi bármelyik tag számára bármelyik program futtatását bármelyik felhasználóként és csoportként.

## Telepített szoftverek

A Linux Mint **Cinnamon** kiadása által alapból feltelepített szoftverek mellett az alábbiak lettek telepítve:

| Név           | Teljes név                         | Szerep                        |
| ------------- | ---------------------------------- | ----------------------------- |
| code          | Visual Studio Code                 | Szöveg szerkeztő / IDE        |
| git           | Git                                | Verzió kezelő rendszer        |
| inkscape      | Inkscape                           | Vektorgrafikus képszerkeztő   |
| jq            | Command-line JSON processor        | CLI JSON feldolgozó           |
| libnss3-tools | Network Security Service libraries | Hálózati biztonság könyvtárak |
| micro         | micro                              | TUI szövegszerkeztő           |
| ranger        | ranger                             | TUI fájlkezelő                |
