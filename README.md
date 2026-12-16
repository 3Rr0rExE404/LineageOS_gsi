# LineageOS 24.0 GSI by 3Rr0rExE404

<img width="2000" height="1000" alt="LineageOS-24 0-GSI-banner" src="https://github.com/user-attachments/assets/cc2af1d5-2ff8-4aa5-9aa0-ef3cea8058af" />

Unofficial Android 17 Generic System Image. Focused on POCO X PRO series devices (xiaomi/mtk).

## Build information

- LineageOS: 24.0
- Android: 17
- Architecture: ARM64
- System-as-Root | A/B-style GSI
- Variants: bvN4, bvNE, bgN4, bgNE
- Build manifest: [here](https://github.com/3Rr0rExE404/treble_manifest/blob/lineage-24.0/manifest.xml)
- Used patches: [here](https://github.com/3Rr0rExE404/treble_patches)
- ~~Built on Arch Linux with a ton of malware from the AUR~~
- Built on Debian 13 (trixie)

## Device compatibility

ARM64 devices supporting Project Treble with a System-as-Root partition layout.

**Compatibility and hardware functionality may vary by device and vendor firmware.**

The builds were tested on rodin, xaga and beyond2lte.

## Patch priority (from the most important)

- POCO X7 PRO (rodin) at first, as it is my primary device
- POCO X8 PRO (klee)
- other POCO / Xiaomi devices with MediaTek
- devices with GKI2 kernel (5.10 and higher)
- devices with GKI1 or legacy kernel (5.4 and lower)

## Build instructions

### 0. Requirements
- any Linux distro
- ~300 GB of free disk space
- some RAM (I recommend 64GB with zram)
- modern CPU
- IQ score > sqrt(2)

### 1. Create the directories

As a first step, you'll have to clone this repository and enter it.
To do that, run these commands:

```bash
git clone https://github.com/3Rr0rExE404/LineageOS_gsi.git
cd LineageOS_gsi
```

### 2. Now make all scripts executable, run this command:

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

The treble app is now used from your compiled version.

It's not necessary to mess with Java versions. The script is prepared for use with the included JDK 21.

### 6. Adjust memory limit in the scripts

Every build script has included ccache and RAM limits. You should adjust them to suit your PC.

### 7. Build your desired variant

VANILLA with EROFS:

```bash
./build-bvNE.sh
```
 
VANILLA with ext4:

```bash
./build-bvN4.sh
```
 
GAPPS with EROFS:

```bash
./build-bgNE.sh
```
 
GAPPS with ext4:

```bash
./build-bgN4.sh
```

### 8. Find built image

After compilation, your image is ready in the target directory. Just enter it and flash system.img on your device.

```bash
cd out/target/product/generic_arm64/
```

### *. Cleanup before update

If you want to update this repository and repeat the whole process without deleting everything just use the reset script and continue from step 4:

```bash
./reset.sh
```

### Credits
These people and projects have helped this project in some way or another, so they should be the ones who receive all the credit:
- [LineageOS Team](https://github.com/LineageOS)
- [TrebleDroid](https://github.com/TrebleDroid)
- [MindTheGapps](https://github.com/MindTheGapps)
- [microG](https://github.com/microg)
- [Phhusson](https://github.com/phhusson)
- [AndyYan](https://github.com/AndyCGYan)
- [Ponces](https://github.com/ponces)
- [Peter Cai](https://github.com/PeterCxy)
- [ChonDoit](https://github.com/ChonDoit)
- [Nazim N ](https://github.com/naz664)
- [mytja](https://github.com/mytja)
- [cawilliamson](https://github.com/cawilliamson)
- [Langsdorff](https://github.com/clangsdorff)
- [Doze-off](https://github.com/Doze-off)
- [MisterZtr](https://github.com/MisterZtr)
- [eyzner](https://github.com/eyzner)
- …and everyone else who contributed along the way

Missing from the list? Open an issue and I'll add you.
