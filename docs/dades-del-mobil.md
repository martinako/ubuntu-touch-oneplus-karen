# Dades del mòbil

| | |
|---|---|
| Comercial | OnePlus Nord 2T 5G |
| Nom intern | `karen` |
| Models | CPH2399, CPH2401 |
| Xip | MediaTek Dimensity 1300 (MT6893) |
| Android de sèrie | 12 (OxygenOS 12.1) |
| Últim Android oficial | 14 |

## El nostre mòbil

| | |
|---|---|
| Model exacte | CPH2399 |
| Versió d'OxygenOS | 14.0 |
| Versió d'Android | 14 |
| "Desbloqueig d'OEM" disponible | ✅ Sí (encara no activat) |

Com que el mòbil té Android 14, la branca del nucli que farem servir és
`oneplus/mt6893_14_14.0.0_nord_2t_5g`.

> No publiquem aquí cap dada personal (IMEI, número de sèrie, etc.).

## Codi font

- Nucli: [OnePlusOSS/android_kernel_oneplus_mt6893](https://github.com/OnePlusOSS/android_kernel_oneplus_mt6893)
  - `oneplus/mt6893_s_12.1_oneplus_nord2t`
  - `oneplus/mt6893_14_14.0.0_nord_2t_5g`
- Device tree del TWRP: `oneplus-karen-roms/android_device_oneplus_karen-twrp`

## Particions que NO es toquen mai

`preloader`, `lk`, `boot_para`, `proinfo`, `nvram`, `nvdata`, `protect1`, `protect2`, `persist`.
Si es fan malbé, el mòbil pot quedar inservible o perdre l'IMEI i el Wi-Fi.
