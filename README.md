# Status

Work in progress. Many things is broken. <br>
It can boot image from *`\EFI\BOOT\BOOTAA64.efi`* in a FAT partiton(FAT32 tested), but it doesn't takes any sence right now;<br>
GRUB booting tested, booting Image function partially works with `console=tty0 earlycon=simplefb,0x7ec50000 video=simplefb:on clk_ignore_unused pd_ignore_unused regulator_ignore_unused maxcpus=1 nosmp nokaslr panic=10` params only, because of broken interrupts<br>
TODO: test the linux witta new fixes<br>
tiny11 aa64 installer booted, win 10 too, need to port touch panel driver from nabu &| fix sysirq
WoA tested, works badly, needs another project branch

## TODO:
- **~~MSDC0~~, MSDC1, ~~Block IO~~**; <br>
- Make ~~GIC~~, SPI/SMBus work.;<br>
- Make BDS see anything else except FAT, idk how and probably its useless _^-^_
- ~~Make GPIO buttons works as the keyboard arrow keys in a early state~~ (no sence)
- ~~**Custom** *`bootaa64.efi`* **booting from EMMC**(TESTED);~~ <br>
- ~~**Watchdog timer kicking/turning off properly**;~~ <br>
- ~~MSDC0 DMA and switching from 50MHz to HS200 SDR(ddr is way too complicated >n<)~~
- USB OTG Testing
- UART Testing
- ~~Normal ACPI Tables~~ and BGRT
- SYSIRQ
- GICv3 Mode
- GPIO Test

# Features: 
| Feature  | Status | Description |
| ------------- | ------------- | ------------------------------ |
| Flashing |  Works | You can flash image via `fastboot flash boot [image.img]`. |
| SimpleFB |  Partially | SimpleFBDxe works properly in a text mode. GOP works too. |
| Logging |  Partially | FrameBufferSerialLib works, but coloring/ESC seqs are broken. |
| EMMC |  Works | Works at 50MHz 8-bit SDR; DMA mode |
| DDR | Works | Yep, now the memory map is fixed! |
| SDMMC |  Not Tested | MSDC1?... idk |
| SPI |  Broken | SPI code/driver is missing. |
| I2C |  Broken | Same as a SPI. |
| Touchscreen | Broken | Does not needed in UEFI phase(i guess) |
| BDS | Works | `BdsDxe` works smoothly. |
| UEFI Shell | Works | Boots into UEFI shell. |
| GPIO | Broken | Driver is missing. |
| NTFS | Partially | NtfsDxe works, but probably causes mem leaks; reading works, booting not |
| WDT | Works | WDT is turned off right now. |
| SMBIOS | Works | SMBIOS tables succesful creating, fixed for the current device |
| GIC/INTS | Broken | Probably works, EDKII GIC driver is on the enforced GICv2 mode |
| SYSIRQ | Broken | ...This SoC has proprietary SYSIRQ Interrupt controller, idk what can I do... >_< |
| etc. | ??? | no drivers... -_-|

## ATTENTION
The main target is a dandelion(2GB), it's not tested on a angelica/other 3-4gb ram garden/blossom devices and they're are not recommended and I guess that it'll detect 2gb of ram only on them<br>
flash ts at ur own risk, good luck =)



### Issues
EMMC DDR is way too complex >n< <br>
Interrupts are broken. idk how to fix ts

# Building
First, clone EDK2:
```
git clone https://github.com/tianocore/edk2 --recursive -b edk2-stable202302
git clone https://github.com/tianocore/edk2-platforms.git
```
Deps:
iasl gcc-aarch64-linux-gnu fastboot adb uuid-dev mkbootimg git
Run `./firstrun.sh`; <br>
Then, `./build.sh` for building or `./baf.sh` for building and flasing;<br>
This should make a boot-uefi.img to be flashed/booted via fastboot.

# Notes
* RTFM;
* KISS;
* DO NOT fake RCA/Response/CMD. (except fake r1)

# Credits
[edk2-exynos7885](https://github.com/sonic011gamer/edk2-exynos7885/) - edk2-mt6765 <br>
[edk2-mt6765](https://github.com/xiaomi-blossom-dev/edk2-mt6765) - forked <br>
[edk2-mtk](https://github.com/linux-mediatek/edk2-mtk) - idea source, WDT turn off code<br>
[vector-edk](https://github.com/hackedteam/vector-edk) - NtfsDxe base


### Feedback:<br>
EMAIL: [emilermekov@national.shitposting.agency](mailto:emilermekov@national.shitposting.agency)<br>
[Telegram](https://t.me/thiscoolworld)<br>



## Some useful info
Panels: <br>
|TDDI/Controller|Panel|
|--------------|--------------|
|FT8006S rev. AB/AC|BOE + Helitai|
|FT8006S rev. AA (focaltech_aa_ts_fw_helitai.bin)
|ICNL9911C|BOE + Tianma/XinLi|
|ICNL9911C (chipone-tddi-tianma.bin)|Tianma|
|ICNL9911C (chipone-tddi-truly.bin)|Truly|
|NT36525B|BOE + Tianma/XinLi|
|NT36525B (novatek_ts_ebbg_fw/mp)|EBBG|
|NT36525B (novatek_ts_hlt_fw/mp)|Helitai|
|NT36525B (novatek_ts_djn_fw/mp)|DJN|
|NT36525B (novatek_ts_truly_fw/mp)|Truly|
|ILI9882N|XinLi|
|Himax HX Series|Unknown|
|GT1151 (gt1151_default_firmware2.img)|?????|

Address list:
|Name|Address|
|--------|----------|
|WDT|0x10007000|
|MSDC0|0x11230000|
|MSDC1|0x11240000|
|GPIO|0x10005000|
|UART0|0x11002000|
|FB|0x7EC50000|
|GICD|0x0C000000|
|GICR|0x0C100000|
