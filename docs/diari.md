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
