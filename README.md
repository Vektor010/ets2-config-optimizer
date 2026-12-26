<div align="center">

<img src="assets/ets2-banner.jpg" width="100%" alt="ETS2 Ultimate Config — NexCore PC Edition"/>

# ⚡ ETS2 Ultimate Config // NexCore PC Edition

**Zero-Mod Optimization & Tuning Suite for Euro Truck Simulator 2 (v1.62.4.2)**  
*64 GB RAM streaming & max draw distance, 180+ km/h keyboard physics, 75% TKL keybindings, engine/turbo audio balance, and 38 verified live radio streams.*

<br/>

[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README.md)
[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.ru.md)
[![Release](https://img.shields.io/github/v/release/Vektor010/ets2-ultimate-guide?style=for-the-badge&color=43D9A3&labelColor=080D18)](https://github.com/Vektor010/ets2-ultimate-guide/releases/latest)
[![ETS2](https://img.shields.io/badge/ETS2-v1.62.4.2-568CFF?style=for-the-badge&labelColor=080D18)](#-quick-launch-one-command-for-everyone)
[![License: MIT](https://img.shields.io/badge/License-MIT-568CFF?style=for-the-badge&labelColor=080D18)](LICENSE)

</div>

---

## 🚀 Quick Launch (One Command for Everyone)

Close **Euro Truck Simulator 2**, open **PowerShell**, paste this line, and press **Enter** — it downloads **`v1.0.0`**, backs up your current configs automatically, and installs the full preset:

```powershell
irm "https://github.com/Vektor010/ets2-ultimate-guide/releases/download/v1.0.0/ETS2-Ultimate-Config-v1.0.0.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

---

<div align="center">

### 📊 AI-Generated Telemetry & Settings Overview

<img src="assets/ets2-gameplay-hud.jpg" width="100%" alt="ETS2 Gameplay & Physics Telemetry HUD"/>

</div>

---

## 📁 Repository Structure

```text
ets2-ultimate-guide/
├── README.md                          # English documentation
├── README.ru.md                       # Русская документация
├── LICENSE                            # MIT License
├── install.ps1                        # One-click installer with automatic backup
├── assets/
│   ├── ets2-banner.jpg                # Hero banner
│   ├── ets2-gameplay-hud.jpg          # Physics & graphics telemetry infographic
│   ├── ets2-keyboard-75.jpg           # 75% keyboard layout diagram
│   └── ets2-tuning-garage.jpg         # Custom fleet garage artwork
└── configs/
    ├── global/
    │   ├── config.cfg                 # Graphics, DX12, draw distance, 64 GB buffer, 128-player convoy
    │   ├── live_streams.sii           # 38 verified live radio streams
    │   └── global_controls.sii        # Global input configuration
    └── profile/
        ├── config.cfg                 # Physics, Power-mode AT, 25% rain, 2.0x income
        ├── config_local.cfg           # Brake 1.6, fixed camera, engine/turbo/radio audio balance
        └── controls.sii               # Ergonomic 75% keyboard layout (no Numpad)
```

---

## 🛫 1. Steam Launch Options

Right-click **Euro Truck Simulator 2** in Steam → **Properties → General → Launch Options**, and paste the line matching your RAM:

| System RAM | Launch Options String |
| :--- | :--- |
| **64 GB RAM** *(Baseline)* | `-nointro -mm_pool_size 32000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` |
| **32 GB RAM** | `-nointro -mm_pool_size 16000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` |
| **16 GB RAM** | `-nointro -mm_pool_size 8000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` |

> [!IMPORTANT]
> When testing **DirectX 12** (`r_device "dx12"`), do **not** add `-rdevice dx11` to Steam Launch Options, otherwise Steam forces DX11.

---

## 🎨 2. Graphics, Smoothness & Draw Distance (`configs/global/config.cfg`)

Tuned for **2560×1440 (2K)**, **RTX 5080**, and **Ryzen 7 9850X3D**:

| Variable | Value | What It Does |
| :--- | :---: | :--- |
| `r_device` | `"dx12"` | Experimental DirectX 12 (SM60). Switch back to `"dx11"` if you encounter instability. |
| `r_buffer_page_size` | `"60"` | Expands asset streaming buffer to eliminate city & convoy micro-stutters. |
| `t_averaging_window_length` | `"0"` | Disables frame-time averaging for tighter frame pacing. |
| `r_scale_x` / `r_scale_y` | `"2"` / `"2"` | **400%** render scaling for razor-sharp 2K clarity. |
| `r_mirror_view_distance` | `"600"` | Extended mirror draw distance (default `400`). |
| `g_lod_factor_traffic` | `"2.0"` | Keeps AI traffic detailed at much longer distances. |
| `g_lod_factor_parked` | `"2.0"` | Prevents parked vehicles from turning into low-poly boxes afar. |
| `g_lod_factor_pedestrian` | `"2.0"` | Doubles pedestrian draw distance. |
| `g_light_distance_factor` / `g_light_span_factor` | `"2"` / `"2"` | Headlights, streetlamps, and traffic lights visible twice as far. |
| `r_color_saturation` | `"1.12"` | Richer sky, sunset, and paint colors with zero FPS loss. |
| `r_dof` / `g_bloom` | `"0"` / `"0.35"` | Removes distant depth-of-field blur and excessive headlight glare. |
| `r_vsync` | `"0"` | Lower input latency (FPS cap `300`). |
| `g_traffic` | `"3.0"` | Dense, lively highway traffic. |
| `g_developer` / `g_console` | `"1"` / `"1"` | Enables developer console (`~`) and freecam (`0`, teleport `F9`). |
| `g_convoy_allow_load` / `g_max_convoy_size` | `"1"` / `"128"` | Enables 128-player Convoy support. |
| `g_save_format` | `"2"` | Writes new saves in plain-text format. |

---

## ⚙️ 3. Physics, Gameplay & Driver Aids (`configs/profile/`)

Built for **high-speed (150–180+ km/h) keyboard driving**:

| Category | Settings | Behavior |
| :--- | :--- | :--- |
| **Braking** | `g_brake_intensity "1.6"` | Strong stopping power for high speeds and traffic lights. |
| **Stability** | `g_truck_stability "0.85"`, `g_trailer_stability "0.85"` | Prevents tipping during sharp `A`/`D` taps at highway speeds. |
| **Suspension** | `g_suspension_stiffness "0.85"`, `g_cabin_suspension_stiffness "0.5"`, `g_driveshaft_torque "0.05"` | Firm, planted chassis with minimal body roll. |
| **Transmission** | `g_adaptive_shift "1.0"` | Power-mode AT — holds gears longer for maximum launch & acceleration. |
| **Keyboard Essentials** | `g_abs "1"`, `g_anti_slip "1"`, `g_hill_brake_assist "1"` | Prevents wheel lockup on `1.6` brakes, stops wheelspin at `780 HP`, holds hills. |
| **Convenience** | `g_blinker_auto_off "1"`, `g_engine_start_auto "1"`, `g_cam_steering "0"` | Auto-cancel blinkers, auto-start on throttle, fixed camera angle. |
| **Disabled Nannies** | `g_lane_assistant "0"`, `g_emergency_brake "0"`, `g_acc "0.0"`, `g_blind_spot "0"`, `g_speed_warning "0"` | No intrusive auto-braking, lane nudges, or speed alarms. |
| **World & Economy** | `g_use_speed_limiter "0"`, `g_police "0"`, `g_fatigue "0"`, `g_bad_weather_factor "0.25"`, `g_detours "0.25"`, `g_income_factor "2.0"` | No speed limiter, fines, or fatigue; 25% rain, rare detours, 2.0× income. |

---

## ⌨️ 4. 75% Keyboard Layout (`configs/profile/controls.sii`)

<div align="center">

<img src="assets/ets2-keyboard-75.jpg" width="100%" alt="75% Keyboard Layout"/>

</div>

Steering sensitivity: `c_rsteersens 0.55`, non-linearity: `c_asteersens 2.50`.

| Action | Key | Action | Key |
| :--- | :---: | :--- | :---: |
| Throttle / Brake / Steer | **`W`** **`S`** **`A`** **`D`** | Engine Start / Stop | **`R`** |
| Retarder (`+` / `−`) | **`E`** / **`Q`** | Attach Trailer / Lift Axle | **`T`** / **`U`** |
| Cruise Control (`Toggle` / `+5` / `-5`) | **`C`** / **`=`** / **`-`** | Radio (`Menu` / `Stations`) | **`Shift + R`** / **`PgUp`**, **`PgDn`** |
| Left Window (`Open` / `Close`) | **`Home`** / **`End`** | Right Window (`Open` / `Close`) | **`Shift + Home`** / **`Shift + End`** |
| Air Suspension (`Front` / `Rear` / `Reset`) | **`Ctrl + ↑/↓`** / **`Alt + ↑/↓`** / **`Ctrl + End`** | Park Brake / Hazards / Engine Brake | **`Space`** / **`F`** / **`B`** |
| Lights / High Beam / Wipers | **`L`** / **`K`** / **`P`** | Freecam (`0`) Move & Teleport | **Arrow Keys**, **`F9`** |

---

## 🔊 5. Audio Balance & 38 Live Radio Streams

- **Cabin Audio (`config_local.cfg`):** Engine `0.50`, Turbo `0.55`, Exhaust `0.45`, Radio `0.50`.
- **38 Verified Live Streams (`configs/global/live_streams.sii`):** Europa Plus, Radio Record (+ Trancemission, Megamix, Deep, Dubstep, Trap, Phonk, Synthwave, Lo-Fi, Chill House, Rock, 80s, 90s, 00s, Russian Mix, Pirate Station, Gop FM, Pump), DFM, Hit FM, Monte Carlo, Retro FM, Nashe Radio, Radio Maximum, Radio Ultra, Radio Jazz, Shanson, TruckersFM, Simulator Radio, and more.

---

## 🚛 6. Truck Tuning & Company Economy Guide (For Beginners)

<div align="center">

<img src="assets/ets2-tuning-garage.jpg" width="100%" alt="ETS2 Custom Fleet Garage"/>

</div>

### How to Tune a Truck for Top Speed & Handling
1. **Best Chassis (`4×2` vs `6×2` vs `8×4`):**
   - **`4×2`** — the lightest and most agile chassis. Best acceleration, sharpest steering, and highest top speed (`170–180+ km/h` without speed limiter).
   - **`6×2 Taglift / Midlift`** — great balance for heavier loads: lift the extra axle when empty or cruising for better turning and lower tire wear.
   - **`8×4` / `6×4`** — only for ultra-heavy Special Transport jobs; very heavy and slow to turn at highway speeds.
2. **Best Engines & Gearboxes:**
   - **Fastest Flagships (2026):** **Volvo FH Aero (`780 HP`)** and **Scania S (`730–770 HP V8`)**.
   - **Overdrive 12-Speed (`OD` / `TO`) + Retarder (`R`):** 12-speed overdrive transmissions reach top speed faster than 16-speed crawler boxes. The **Retarder** adds zero weight and zero speed penalty — it smoothly slows you down from `160+ km/h` without locking your wheels.
3. **How to Keep Your Company Profitable (AI Drivers & Coaches):**
   - **Max Driver Skills:** Focus on `Long Distance`, `High-Value`, `Fragile`, `Just-in-Time`, and `ADR` so drivers never lose money on wages/tolls.
   - **Don't Lock AI Drivers to Specialized Trailers:** Leave AI trucks without personal trailers so they always find profitable return cargo in both directions.
   - **Coaches DLC (2026):** Bus/coach profits depend on `bus_experience_points`, smooth driving (passenger comfort), and sticking to the timetable.

### One-Click Install (Windows PowerShell)

---

## 🏷️ Search Tags (Topics)

`ets2` · `euro-truck-simulator-2` · `ets2-config` · `ets2-tuning` · `ets2-radio` · `75-percent-keyboard` · `gaming-tweaks` · `powershell` · `dx12` · `64gb-ram`

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ If this repository helped your setup — drop a [Star](https://github.com/Vektor010/ets2-ultimate-guide/stargazers) and join our [Telegram](https://t.me/nexcorepc/) community!**

</div>

<p align="center">Released under the <a href="LICENSE"><b>MIT License</b></a>.</p>
