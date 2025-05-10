#### Create success.svg

```bash
wget -O success.svg 'https://img.shields.io/badge/Sikeres-238636?style=flat-square'
```

#### Create mint-date.svg

```bash
date=$(date +'%Y. %m. %d.')
urlSafeDate="${date// /%20}"
wget -O mint-date.svg "https://img.shields.io/badge/$urlSafeDate-9e6a03?style=flat-square&label=Ellenőrzés%20dátuma"
```

#### Create mint-summary.svg

```bash
num=15
wget -O mint-summary.svg "https://img.shields.io/badge/$num%20/%20$num-238636?style=flat-square&label=Sikeres%20tesztek"
```
