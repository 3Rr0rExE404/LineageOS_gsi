English | [Polski](README-PL.md)

### Source: OK, Build & testing is progress ...
Please wait, all variants will be available soon.

### To get started with building the unofficial LineageOS 24.0 GSI together with the patches:
You'll need to have an IQ score greater than sqrt(2). If you lack common sense, just drop it.

### 1. Create the directories

As a first step, you'll have to clone this repository and enter it.
To do that, run these commands:

```bash
git clone https://github.com/3Rr0rExE404/LineageOS_gsi.git
cd LineageOS_gsi
```

### 2. To make scripts executable, run this command:

```bash
chmod +x *.sh
```

### 3. Clone the LineageOS base and my manifest:
 
```bash
./init.sh
```

### 4. Afterwards, sync the source by running script:

```bash
./sync.sh
```

### 5. Next, apply patches:

```bash
./patch.sh
```

### *. Building treble_app

treble_app is now used from your compiled version.  
It's not necessary to mess with Java versions. Having several versions installed at the same time does not cause any conflicts.


### 6. Build the desired variant

VANILLA with erofs:

```bash
./build-bvNE.sh
```
 
VANILLA with ext4:

```bash
./build-bvN4.sh
```
 
GAPPS with erofs:

```bash
./build-bgNE.sh
```
 
GAPPS with ext4:

```bash
./build-bgN4.sh
```

### 7. Find built image

After compilation, your image is ready in the target directory. Just enter it and flash system.img on your device.

```bash
cd out/target/product/generic_arm64/
```

### *. Cleanup before update

If you want to update repository and repeat whole process without deleting everything just use reset script and continue from step 4:

```bash
./reset.sh
```

### Credits
These people have helped this project in some way or another, so they should be the ones who receive all the credit:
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
