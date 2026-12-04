Polski | [English](README.md)
### Aby rozpocząć tworzenie nieoficjalnego obrazu GSI systemu LineageOS 24.0 wraz z poprawkami:
Musisz mieć więcej IQ niż 2 pod pierwiastkiem. Jeśli nie jesteś rozgarnięty to odpuść temat.

### 1. Tworzenie katalogów

Najpierw musisz sklonować to repozytorium i wejść w jego katalog.
Aby to zrobić wykonaj poniższe polecenia:

```bash
git clone https://github.com/3Rr0rExE404/LineageOS_gsi.git
cd LineageOS_gsi
```

### 2. Aby uczynić skrypty wykonywalnymi użyj tej komendy:

```bash
chmod +x *.sh
```

### 3. Sklonuj bazę LineageOS i mój manifest:
 
```bash
./init.sh
```

### 4. Następnie zsynchronizuj źródła wykonując skrypt:

```bash
./sync.sh
```

### 5. Teraz zastosuj poprawki:

```bash
./patch.sh
```

### *. Budowanie treble_app

Aplikację treble_app teraz kompiluje się samodzielnie. Nie musisz jednak nic robić, każdy skrypt budujący to robi.
Nie jest konieczne kombinowanie z wersjami Javy. Instalacja kilku wersji jednocześnie nie powoduje żadnych konfliktów.

### 6. Budowanie pożądanego wariantu

VANILLA z erofs:

```bash
./build-bvNE.sh
```
 
VANILLA z ext4:

```bash
./build-bvN4.sh
```
 
GAPPS z erofs:

```bash
./build-bgNE.sh
```
 
GAPPS z ext4:

```bash
./build-bgN4.sh
```

### 7. Znajdź zbudowany obraz

Po kompilacji twój obraz jest gotowy w katalogu docelowym. Po prostu to niego wejdź i wgraj system.img na swoje urządzenie.

```bash
cd out/target/product/generic_arm64/
```

### *. Czyszczenie przed aktualizacją

Jeśli chcesz zaktualizować repozytorium i powtórzyć cały proces nie usuwając wszystkiego, po prostu użyj skryptu resetu i kontynnuj od kroku 4:

```bash
./reset.sh
```

### Podziękowania
Ci ludzie przyczynili się w pewnym stopniu do powstania tego projektu, więc należą im się stosowne podziękowania.
- [LineageOS Team](https://github.com/LineageOS)
- [Phhusson](https://github.com/phhusson)
- [AndyYan](https://github.com/AndyCGYan)
- [Ponces](https://github.com/ponces)
- [Peter Cai](https://github.com/PeterCxy)
- [Iceows](https://github.com/Iceows)
- [ChonDoit](https://github.com/ChonDoit)
- [Nazim N ](https://github.com/naz664)
- [Ahnet](https://github.com/ahnet-69)
- [mytja](https://github.com/mytja)
- [cawilliamson](https://github.com/cawilliamson)
- [Doze-off](https://github.com/Doze-off)
- [MisterZtr](https://github.com/MisterZtr)
