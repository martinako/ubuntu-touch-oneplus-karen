# Ubuntu Touch per al OnePlus Nord 2T (karen)

> **English:** Work-in-progress attempt to port [Ubuntu Touch](https://ubports.com) to the
> OnePlus Nord 2T 5G (codename `karen`, MediaTek Dimensity 1300 / MT6893).
> Nothing works yet — this repository documents the process step by step.
> Issues and help are welcome (English or Catalan).

Intent de portar **Ubuntu Touch** al **OnePlus Nord 2T 5G**. Ningú ho ha fet abans,
així que aquest repositori documenta tot el procés, errors inclosos.

⚠️ **Encara no funciona res. No ho instal·lis al teu mòbil.**

## El mòbil

| | |
|---|---|
| Model | OnePlus Nord 2T 5G (CPH2399 / CPH2401) |
| Nom intern | `karen` |
| Xip | MediaTek Dimensity 1300 (MT6893) |
| Android de sèrie | 12 (OxygenOS 12.1) |

## Estat

| Fase | Estat |
|---|---|
| Codi del nucli publicat per OnePlus | ✅ Trobat |
| Bootloader desbloquejable | ✅ Sí (oficial, amb `fastboot`) |
| Dades del mòbil recollides | ✅ CPH2399, OxygenOS 14 |
| Nucli compilat amb configuració Halium | ✅ Compila |
| Arrencada fins a terminal (SSH per USB) | ⬜ |
| Interfície gràfica (Lomiri) | ⬜ |

Quan arrenqui, aquí hi haurà la taula de què funciona (pantalla, Wi-Fi, so, trucades...).

## Documentació

- [Diari del projecte](docs/diari.md): què fem cada dia, pas a pas.
- [Dades del mòbil](docs/dades-del-mobil.md): informació tècnica i fonts.

## Recursos

- Codi del nucli de OnePlus: [OnePlusOSS/android_kernel_oneplus_mt6893](https://github.com/OnePlusOSS/android_kernel_oneplus_mt6893)
  (branques `mt6893_s_12.1_oneplus_nord2t` i `mt6893_14_14.0.0_nord_2t_5g`)
- Guia oficial per portar Ubuntu Touch: [docs.ubports.com – Porting](https://docs.ubports.com/en/latest/porting/introduction/index.html)
- Port antic del germà, el Nord 2 (`denniz`, mateix xip): [devices.ubuntu-touch.io/device/denniz](https://devices.ubuntu-touch.io/device/denniz/release/xenial)
- TWRP no oficial per al Nord 2T: [fil d'XDA](https://forum.xda-developers.com/t/recovery-unofficial-twrp-3-7-0_12-0-for-oneplus-nord-2t-karen.4503617/)

## Llicència

GPL-3.0. El codi del nucli Linux que es publiqui manté la seva llicència original (GPL-2.0).
