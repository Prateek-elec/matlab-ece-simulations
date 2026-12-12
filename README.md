<div align="center">

<img src="docs/banner.png" alt="MATLAB ECE Simulations" width="100%"/>

**Visual MATLAB simulators for electronics and communication engineering: a 7-level course on the 1N4148 diode, and an interactive 3D indoor RF ray tracer.**

![MATLAB](https://img.shields.io/badge/MATLAB-R2026a-E16737?style=for-the-badge)
![Devices](https://img.shields.io/badge/semiconductor-device%20physics-8b5cf6?style=for-the-badge)
![RF](https://img.shields.io/badge/RF-ray%20tracing-0ea5e9?style=for-the-badge)
![License](https://img.shields.io/badge/license-MIT-22c55e?style=for-the-badge)

</div>

---

## Highlights

- 📈 **One concept per level:** the diode course adds exactly one new physical effect at a time, from Shockley to reverse recovery.
- 🛰️ **See Wi-Fi bounce around a room:** 3D rays, reflections, path loss, SNR and delay spread per receiver.
- 🧮 **Real physics, not cartoons:** Newton-Raphson I-V solver, SPICE-style temperature scaling, FSPL and multipath statistics.
- 🧰 **Plain MATLAB, no toolboxes:** nothing to buy or install beyond MATLAB itself, so it works on a basic student licence.
- ▶️ **Runs out of the box:** every script was run in MATLAB R2026a and produced the figures below.

## 1. DiodeTutor: the 1N4148 diode in 7 levels

```matlab
cd diode-tutor
DiodeTutor          % level menu
DiodeTutor(3)       % jump to Level 3
Level5_SelfHeating  % or run any level directly
```

| Level | Concept | |
|---|---|---|
| 1 | Shockley equation | <img src="docs/diode_level1.png" width="360" alt="Level 1"/> |
| 2 | Series resistance | <img src="docs/diode_level2.png" width="360" alt="Level 2"/> |
| 3 | Reverse breakdown | <img src="docs/diode_level3.png" width="360" alt="Level 3"/> |
| 4 | Temperature effects | <img src="docs/diode_level4.png" width="360" alt="Level 4"/> |
| 5 | Self-heating feedback | <img src="docs/diode_level5.png" width="360" alt="Level 5"/> |
| 6 | Junction and diffusion capacitance | <img src="docs/diode_level6.png" width="360" alt="Level 6"/> |
| 7 | Reverse recovery | <img src="docs/diode_level7.png" width="360" alt="Level 7"/> |

Shared physics lives in `diode_params.m` (1N4148 model), `IS_T.m` (temperature-scaled saturation current) and `solveI.m` (Newton-Raphson I-V solver). `vi_diode_intro.m` is the original one-page warm-up. Full guide: [diode-tutor/README.md](diode-tutor/README.md).

## 2. Indoor RF ray tracer

<img src="docs/rf_ray_tracing.png" width="100%" alt="3D indoor RF ray tracing at 2.4 GHz"/>

```matlab
cd rf-ray-tracing
simulation_v3            % opens the interactive simulator
help simulation_v3       % concept map
```

A furnished office at 2.4 GHz: rays launched from the access point reflect off walls and furniture, colour-coded by received power. Each receiver reports received power, SNR, number of multipath components, RMS delay spread and coherence bandwidth, with on-screen notes explaining each idea.

## Changelog

**Physics and plot fixes (Nov 2026)**

| Where | Problem | Fix |
|---|---|---|
| `IS_T.m` (Levels 4, 5) | Temperature scaling of the saturation current left out the ideality factor *n*, overstating leakage at 125 °C ~100× and the forward-voltage shift to −4.7 mV/°C | Uses the SPICE form `(T/T0)^(3/n)·exp(Eg·q/(n·k)·(1/T0 − 1/T))`: now −1.7 mV/°C, in line with the 1N4148 datasheet (~−2 mV/°C) |
| Level 4 | The "log scale" panel was linear (`hold on` before `semilogy`), the I<sub>S</sub>(T) inset only showed one bar, and the ΔV<sub>f</sub> arrow was drawn across both panels | Real log axes, and the arrow is placed in data units on its own panel |
| Levels 4, 6, 7 | Legends listed helper lines as `data1 … data9` | Legends show only the named curves (`clean_legend.m`) |
| Level 7 | Datasheet label printed a literal `\n` | Two-line label |
| RF ray tracer | Single-path receivers reported a coherence bandwidth of "1000000 MHz" (division by a zero delay spread) | Reported as *flat (1 path)* |
| RF ray tracer | `clear` at the top wiped the user's workspace | Resets only the simulator's own state |

**Made runnable when first published**

| File | Problem | Fix |
|---|---|---|
| `diode_utils.m` | Held 5 helper functions in one file, but MATLAB only lets other files call the first one, so every level failed with *"Unrecognized function diode_params"* | Split into `diode_params.m`, `IS_T.m`, `solveI.m`, `print_separator.m` and `heading.m` |
| `Level3_Breakdown.m` | A Python-style `for [a, b, c] = …` loop (invalid MATLAB) with an empty body | Removed; the plot is unchanged |
| `simulation_v3.m` | Annotation boxes read a cell table as structs (`cs{k}.String`), which crashed on start | Read the table directly (`cs{k,4}`, `cs{k,2}`) |
| `v-i diode.m` | File name with a space and hyphen can't be called by name | Renamed to `vi_diode_intro.m` |

## Applications

- Teaching diode physics step by step
- Visualising indoor Wi-Fi coverage and multipath
- Lab assignments for electronics and communication courses

## FAQ

<details><summary><b>Do I need toolboxes?</b></summary>

Base MATLAB runs the core; check each script header for extras.

</details>

## Related searches

If you were looking for any of these, you are in the right place: **MATLAB diode simulation** · **PN junction MATLAB** · **RF ray tracing MATLAB** · **indoor propagation simulation** · **ECE MATLAB projects**.


## More projects

<table>
<tr>
<td width="33%" align="center"><a href="https://github.com/Prateek-elec/ardupilot-flight-test-lab"><img src="https://raw.githubusercontent.com/Prateek-elec/ardupilot-flight-test-lab/main/docs/banner.png" alt="ArduPilot Flight Test Lab"/></a><br/><sub><b><a href="https://github.com/Prateek-elec/ardupilot-flight-test-lab">ArduPilot Flight Test Lab</a></b></sub></td>
<td width="33%" align="center"><a href="https://github.com/Prateek-elec/pcbly-toolkit"><img src="https://raw.githubusercontent.com/Prateek-elec/pcbly-toolkit/main/docs/banner.png" alt="PCBly PCB calculator"/></a><br/><sub><b><a href="https://github.com/Prateek-elec/pcbly-toolkit">PCBly PCB calculator</a></b></sub></td>
<td width="33%" align="center"><a href="https://github.com/Prateek-elec/ardupilot-log-doctor"><img src="https://raw.githubusercontent.com/Prateek-elec/ardupilot-log-doctor/main/docs/banner.png" alt="ArduPilot Log Doctor"/></a><br/><sub><b><a href="https://github.com/Prateek-elec/ardupilot-log-doctor">ArduPilot Log Doctor</a></b></sub></td>
</tr>
</table>

## License

[MIT](LICENSE) © Prateek Sarkar

---

<div align="center">

### Found this useful?

**Drop a ⭐ so more students find it, and share it with someone learning electronics.**

[![Share on X](https://img.shields.io/badge/share%20on-X-000000?style=for-the-badge&logo=x&logoColor=white)](https://twitter.com/intent/tweet?text=Learn%20diode%20physics%20and%20Wi-Fi%20propagation%20by%20watching%20MATLAB%20simulate%20them%20%F0%9F%93%88&url=https%3A%2F%2Fgithub.com%2FPrateek-elec%2Fmatlab-ece-simulations)
[![Share on LinkedIn](https://img.shields.io/badge/share%20on-LinkedIn-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/sharing/share-offsite/?url=https%3A%2F%2Fgithub.com%2FPrateek-elec%2Fmatlab-ece-simulations)
[![Follow](https://img.shields.io/badge/follow-@Prateek--elec-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Prateek-elec)

</div>
