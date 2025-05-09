A Windows 11 Pro kliens gép célja, hogy az Ubuntu szerver által biztosított szolgáltatásokat igénybe lehessen venni, illetve elősegítse a fejlesztést docker környezetben.

Az eszköz DHCP segítségével konfigurálja a hálózati interfészét.

## Létrehozott felhasználó

Microsoft online fiók

## Telepített szoftverek

| WinGet ID                  | Teljes név         | Szerep                      |
| -------------------------- | ------------------ | --------------------------- |
| Google.Chrome              | Google Chrome      | Webböngésző                 |
| Microsoft.WindowsTerminal  | Windows Terminal   | Modern terminál alkalmazás  |
| Microsoft.VisualStudioCode | Visual Studio Code | Kódszerkesztő               |
| OpenJS.NodeJS              | Node.js            | JavaScript futtatókörnyezet |
| Git.Git                    | Git                | Verziókezelő rendszer       |
| GitHub.GitHubDesktop       | GitHub Desktop     | GitHub grafikus kliens      |
| VideoLAN.VLC               | VLC                | Médialejátszó               |
| Python.Python.3.13         | Python 3.13        | Programozási nyelv          |
| Postman.Postman            | Postman            | API tesztelő eszköz         |
| Docker.DockerDesktop       | Docker Desktop     | Konténerizációs platform    |
| -                          | WSL2               | Windows alrendszer Linuxhoz |

A kliens konfigurációját a [távoli szkriptünk](../tree/main/scripts/client) végzi el.
