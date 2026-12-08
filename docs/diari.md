# Diari del projecte

## 2026-12-08 · Dia 1: és possible?

**Pregunta:** es pot posar Ubuntu al Nord 2T?

- **Ubuntu Touch** no té cap versió per al Nord 2T. **postmarketOS** tampoc.
- Un mòbil no pot arrencar Ubuntu des d'un USB: el *bootloader* només carrega el sistema de la memòria interna.
- L'opció real és **fer el port nosaltres**, amb **Halium**: Ubuntu Touch aprofita els
  controladors de l'Android del mòbil en lloc de reescriure'ls.

**Què hem comprovat (sense tocar el mòbil):**

- ✅ OnePlus ha publicat el codi del nucli: repositori
  [OnePlusOSS/android_kernel_oneplus_mt6893](https://github.com/OnePlusOSS/android_kernel_oneplus_mt6893),
  amb les branques:
  - `oneplus/mt6893_s_12.1_oneplus_nord2t` (Android 12)
  - `oneplus/mt6893_14_14.0.0_nord_2t_5g` (Android 14)
- ✅ El bootloader es desbloqueja oficialment amb `fastboot flashing unlock` (esborra el mòbil).
- ✅ Existeix un TWRP no oficial i el seu *device tree* és públic (`oneplus-karen-roms`).
- ✅ El Nord 2 (`denniz`) té el mateix xip i va tenir un port d'Ubuntu Touch (abandonat). Ens pot servir de referència.

**Riscos que tenim clars:**

- Desbloquejar esborra totes les dades.
- En els OnePlus amb MediaTek, si es trenca la part d'arrencada, la recuperació d'emergència
  necessita eines oficials. Mai tocarem les particions `preloader`, `lk` ni `boot_para`.

**Dades del nostre mòbil:** CPH2399, OxygenOS 14.0 (Android 14). L'opció
"Desbloqueig d'OEM" hi és. Farem servir la branca del nucli d'Android 14:
`oneplus/mt6893_14_14.0.0_nord_2t_5g`.

### El nucli

- El nucli de OnePlus és un **Linux 4.19**. El Nord 2T hi apareix com a **projecte 21881**
  (`arch/arm64/boot/dts/mediatek/oplus6893_21881.dts`, que inclou `mt6893_Karen_sn100.dtsi`).
- ❌ **El codi de OnePlus no compila tal com està.** Hi falten molts directoris amb els
  controladors propis d'OPLUS (`kernel/sched_assist`, `drivers/input/oplus_fp_drivers`,
  `drivers/input/touchscreen/oplus_touchscreen`, sensors...).
- ✅ **Solució:** fem servir el nucli de la comunitat LineageOS,
  [mt6893-development/android_kernel_oplus_mt6893](https://github.com/mt6893-development/android_kernel_oplus_mt6893)
  (branca `lineage-23.2`, Linux 4.19.325), que ja té aquestes peces. Defconfig: `mt6893_defconfig`.
- Paràmetres de la imatge d'arrencada, trets de
  [android_device_oplus_mt6893-common](https://github.com/mt6893-development/android_device_oplus_mt6893-common):
  header v2, pagesize 2048, base `0x40078000`, `Image.gz`, cmdline `bootopt=64S3,32N2,64N2`.

### Opcions d'Ubuntu Touch

- Hem passat l'script `check-kernel-config` de [Halium](https://github.com/Halium/halium-boot)
  per activar el que necessita Ubuntu Touch (namespaces, cgroups, DEVTMPFS, VT, AppArmor...).
  El resultat és a [`kernel/halium.config`](../kernel/halium.config).
- AppArmor queda com a seguretat per defecte. ⚠️ Per al confinament complet de les apps,
  probablement caldrà aplicar els pedaços d'AppArmor que fa servir UBports per als nuclis antics.
- Les eines oficials (`halium-generic-adaptation-build-tools`) admeten **Halium 14**, que
  encaixa amb l'Android 14 del mòbil. Primer esborrany de configuració: [`deviceinfo`](../deviceinfo).

### Ubuntu Touch o Droidian?

L'objectiu és un **"mini PC mòbil"**: teclat tàctil, i mode escriptori amb teclat i ratolí Bluetooth.
(El Nord 2T no treu imatge pel USB-C, així que tot serà a la pantalla del mòbil.)

- **Droidian** (Debian + Phosh) seria el més semblant a un PC, però encara
  [no admet Halium 14](https://github.com/droidian/porting-guide/discussions/39).
- **Ubuntu Touch** sí que admet Halium 14, té mode escriptori (convergència) i apps de PC amb Libertine.

**Decisió:** seguim amb **Ubuntu Touch**. El nucli és comú, així que si més endavant Droidian
admet Halium 14, es podrà provar aprofitant aquesta feina.

### Primera compilació ✅

- El nucli **compila sense errors** amb les opcions de Halium (clang 18, 13 minuts amb 4 nuclis).
- Surt `Image.gz` (18 MB) i el dtb principal `mt6893.dtb`. No toquem la partició `dtbo`: s'hi queda l'original.
- Primera imatge de prova, `boot-karen-prova1.img`: nucli + ramdisk de Halium + dtb, header v2.
  Es pot refer amb [`scripts/build-boot.sh`](../scripts/build-boot.sh).

**Què esperem de la prova 1:** no hi ha cap Ubuntu instal·lat, així que el ramdisk no trobarà el
sistema i obrirà una **consola de depuració per USB**. Si l'ordinador veu una xarxa nova pel cable
(`192.168.2.15`), vol dir que el nucli arrenca. Seria la primera fita.
