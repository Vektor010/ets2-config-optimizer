<div align="center">

<img src="assets/ets2-banner.jpg" width="100%" alt="ETS2 Ultimate Config — NexCore PC Edition"/>

# ⚡ ETS2 Ultimate Config // NexCore PC Edition

**Zero-Mod Optimization, Physics, Tuning & Ready-to-Play Save Profile for Euro Truck Simulator 2**  
*Universal presets for 16 / 32 / 64 GB RAM, 180+ km/h keyboard physics, 75% keybindings, 38 live radio streams, and a clean maxed-out `NexCorePC` savegame (389 cities, 237 garages, 355 drivers, 1.99B balance).*

<br/>

[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README.md)
[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.ru.md)
[![Release](https://img.shields.io/github/v/release/Vektor010/ets2-config-optimizer?style=for-the-badge&color=43D9A3&labelColor=080D18)](https://github.com/Vektor010/ets2-config-optimizer/releases/latest)
[![Savegame](https://img.shields.io/badge/Save_Profile-NexCorePC_Ready-FF2E93?style=for-the-badge&labelColor=080D18)](#-ready-to-play-save-profile-nexcorepc)
[![License: MIT](https://img.shields.io/badge/License-MIT-568CFF?style=for-the-badge&labelColor=080D18)](LICENSE)

</div>

---

## 🚀 Quick Launch (One Command — Pick Your PC Tier)

Every release bundle includes the **cleaned `NexCorePC` profile** (389 cities, 237 garages, 355 max-skill drivers, `1.99B` balance, tuned fleet), **38 live radio stations**, and **75% keyboard controls** — only graphics and memory streaming scale to your PC.

Close **Euro Truck Simulator 2**, open **PowerShell**, and paste the command for your PC *(automatically backs up your existing files)*:

- **1️⃣ Weak / Mid-Range PC (16 GB RAM, 1080p, 100% Scale, DX11):**
```powershell
irm "https://github.com/Vektor010/ets2-config-optimizer/releases/download/v1.0.0/ETS2-NexCorePC-1-Weak-PC.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

- **2️⃣ Medium / Gaming PC (32 GB RAM, 1440p, 200% Scale, DX11):**
```powershell
irm "https://github.com/Vektor010/ets2-config-optimizer/releases/download/v1.0.0/ETS2-NexCorePC-2-Medium-PC.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

- **3️⃣ High-End / Ultra PC (64 GB RAM, 2K/4K, 400% Scale, Draw Distance 600, DX12):**
```powershell
irm "https://github.com/Vektor010/ets2-config-optimizer/releases/download/v1.0.0/ETS2-NexCorePC-3-Ultra-PC.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

---

<div align="center">

### 📊 AI-Generated Telemetry & Settings Overview

<img src="assets/ets2-gameplay-hud.jpg" width="100%" alt="ETS2 Gameplay & Physics Telemetry HUD"/>

</div>

---

## 📁 Repository Structure

```text
ets2-config-optimizer/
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

## 💾 Ready-to-Play Save Profile (`NexCorePC`)

Every release bundle includes a **clean, ready-to-play savegame (`NexCorePC`)** — your existing profiles stay untouched:

| What's Included in `NexCorePC` | Details |
| :--- | :--- |
| **Balance & Level** | `1,999,999,999` cash, max truck skills, `200,000` coach XP (Coaches career ready) |
| **Map & Dealers** | **389 cities** visited, **389 truck dealers** & **389 recruitment agencies** unlocked |
| **Garages & Empire** | **237 garages** upgraded to max 5-slot size |
| **Fleet & Drivers** | **355 max-skill AI drivers** (`10.0`, no trailer lock), **420 tuned trucks** (`0%` wear, top engines + retarders) |
| **Safety & Rollback** | Your existing profiles stay untouched; `install.ps1` backs up your files first |

> [!NOTE]
> **About DLCs:** the configs (graphics, physics, 75% keybindings, audio, radio) work **on any ETS2 installation, even with zero DLCs**, when applied to your own profile. The ready-to-play **`NexCorePC`** savegame (389 cities, 237 garages) requires **the full set of map DLCs** — if you are missing map DLCs, simply apply the configs to your existing profile.

---

## 🛫 1. Steam Launch Options (For Any PC: 16 / 32 / 64 GB RAM)

Right-click **Euro Truck Simulator 2** in Steam → **Properties → General → Launch Options**, and paste the line matching your RAM:

| System RAM | Launch Options String | Streaming Buffer (`r_buffer_page_size`) |
| :--- | :--- | :---: |
| **16 GB RAM** *(Weak / Mid PC)* | `-nointro -rdevice dx11 -mm_pool_size 8192 -mm_max_tmp_buffers_size 1000` | `"50"` |
| **32 GB RAM** *(Gaming PC)* | `-nointro -rdevice dx11 -mm_pool_size 16384 -mm_max_tmp_buffers_size 2000` | `"50"` |
| **64 GB RAM** *(High-End PC, DX12)* | `-nointro -mm_pool_size 32768 -mm_max_tmp_buffers_size 2000` | `"50"` |

> [!IMPORTANT]
> `-mm_max_resource_size` is deprecated in modern ETS2 builds. **Weak & Medium presets** force stable **`dx11`** to prevent traffic stutters, while the **Ultra preset (`64 GB / RTX 4070+`)** uses **`dx12`** (omit `-rdevice dx11` from Steam Launch Options for Ultra).

---

## 🎨 2. Graphics, Smoothness & Anti-Stutter (`configs/presets/`)

All 3 release presets are tuned around real-world GPU/CPU benchmarks (2025–2026) — **grass is disabled (`0`) and frame-time smoothing is enabled (`100`) across all tiers**:

| PC Tier & Example GPUs | Renderer | Scale | Mirrors | Expected FPS | Traffic / `SSAO` |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **🟢 Weak (`GTX 1650 / 1660 / RX 580`, 16 GB, 1080p)** | **`DX11`** | `100%` | `100%` / `150` | **~70–90+ FPS** | `1.0` / `0` |
| **🟡 Medium (`RTX 3060 / 4060`, 32 GB, 1080p–1440p)** | **`DX11`** | `200%` | `100%` / `200` | **~75–95+ FPS** *(1080p)* / **~55–70+ FPS** *(1440p)* | `1.2` / `1` |
| **🔴 Ultra (`RTX 4070 / 4080 / 4090`, 64 GB, 2K–4K)** | **`DX12`** | `200%` | `200%` / `250` | **~90–120+ FPS** *(1440p)* / **~75–95+ FPS** *(4K)* | `1.5` / `1` |

### Full Variable Reference (`config_ultra.cfg`):

| Variable | Value | What It Does |
| :--- | :---: | :--- |
| `r_device` | `"dx12"` | DirectX 12 for flagship GPUs (`RTX 4070+`); **Weak / Medium presets** use stable **`"dx11"`**. |
| `g_grass_density` | `"0"` | Disables 3D roadside grass for a major FPS boost on highways. |
| `r_buffer_page_size` | `"50"` | Optimal asset streaming buffer to prevent city & traffic stutters. |
| `t_averaging_window_duration` / `length` | `"120"` / `"100"` | Smooths frame pacing during heavy AI traffic spikes. |
| `r_scale_x` / `r_scale_y` | `"2"` / `"1"` | **200%** render scaling — crisp TAA image with high FPS. |
| `r_mirror_view_distance` | `"250"` | Balanced mirror draw distance that saves GPU/CPU cycles in cities. |
| `g_lod_factor_traffic` / `parked` | `"1.0"` / `"1.0"` | Keeps single-core CPU traffic load under control. |
| `g_lod_factor_pedestrian` | `"2.0"` | Comfortable pedestrian draw distance in cities. |
| `g_light_distance_factor` / `g_light_span_factor` | `"1"` / `"1"` | Standard headlight & streetlamp range without night FPS drops. |
| `r_color_saturation` | `"1.12"` | Richer sky, sunset, and paint colors with zero FPS loss. |
| `r_dof` / `g_bloom` | `"0"` / `"0.35"` | Removes distant depth-of-field blur and excessive headlight glare. |
| `r_vsync` | `"0"` | Lower input latency (FPS cap `300`). |
| `g_traffic` | `"1.5"` | Lively traffic without CPU bottlenecks (`1.0` / `1.2` / `1.5` across tiers). |
| `g_developer` / `g_console` | `"1"` / `"1"` | Enables developer console (`~`) and freecam (`0`, teleport `Ctrl + F9`). |
| `g_convoy_allow_load` / `g_max_convoy_size` | `"1"` / `"128"` | Enables 128-player Convoy support. |
| `g_save_format` | `"2"` | Writes new saves in plain-text format. |

---

## ⚙️ 3. Physics, Gameplay & Driver Aids (`configs/profile/`)

Built for **high-speed (150–180+ km/h) keyboard driving**:

| Category | Settings | Behavior |
| :--- | :--- | :--- |
| **Braking** | `g_brake_intensity "1.6"` | Strong stopping power for high speeds and traffic lights. |
| **Stability** | `g_truck_stability "1.0"`, `g_trailer_stability "1.0"` | Maximum stability — prevents tipping during sharp `A`/`D` taps at highway speeds. |
| **Suspension** | `g_suspension_stiffness "0.9"`, `g_cabin_suspension_stiffness "0.65"`, `g_driveshaft_torque "0.05"` | Firm, planted chassis with minimal body roll. |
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

Steering sensitivity: `c_rsteersens 0.25`, non-linearity: `c_steer_func 0.55`, auto-return: `c_asteersens 3.00`.

| Action | Key | Action | Key |
| :--- | :---: | :--- | :---: |
| Throttle / Brake / Steer | **`W`** **`S`** **`A`** **`D`** | Engine Start / Stop | **`R`** |
| Retarder (`+` / `−`) | **`E`** / **`Q`** | Attach Trailer / Lift Axle | **`T`** / **`U`** |
| Cruise Control (`Toggle` / `+5` / `-5`) | **`C`** / **`=`** / **`-`** | Radio (`Menu` / `Play-Stop` / `Stations` / `Volume`) | **`Shift + R`** / **`Del`** / **`PgUp`**, **`PgDn`** / **`Shift + PgUp/PgDn`** |
| Left Window (`Open` / `Close`) | **`Home`** / **`End`** | Right Window (`Open` / `Close`) | **`Shift + Home`** / **`Shift + End`** |
| Air Suspension (`Front` / `Rear` / `Reset`) | **`Ctrl + ↑/↓`** / **`Alt + ↑/↓`** / **`Ctrl + End`** | Park Brake / Hazards / Engine Brake | **`Space`** / **`F`** / **`B`** |
| Lights / High Beam / Wipers | **`L`** / **`K`** / **`P`** | Freecam (`0`) Move & Teleport | **Arrow Keys**, **`Ctrl + F9`** |
| Convoy Chat / Quick Phrases | **`\`** / **`Shift + Y`** | Left / Right Blinkers | **`[`** / **`]`** |

---

## 🔊 5. Audio Balance & 52 Russian MP3 Radio Streams

- **Cabin Audio (`config_local.cfg`):** Engine `0.50`, Turbo `0.55`, Exhaust `0.45`, Radio `0.50`.
- **52 Verified Russian Live Streams (100% HTTP MP3, zero `.aacp`):** Europa Plus, Dorognoe Radio (+ Dance), Russkoe Radio, DFM, Radio Record, STUDIO 21 (Rap), Russian Rap / Beats, Custom Streams (`Made In Russia Dance`, `Anon.FM`, `Alyaxen`, `SpaceSynth.Ru`, `Vladivostok FM`, `1000 HITS`), Radio Maximum, Nashe Radio (+ Rock), Radio Ultra, ROCK FM (Heavy, 80s, 90s, 00s), Radio Shanson, Marusya FM, Radio Dacha, Radio Vanya, Piter FM, Novoe Radio, Hit FM, RUSHITS, Mixadance FM, Yunost, Yalta FM, Retro FM, Radio 7, Eldoradio, Monte Carlo, Radio Jazz, Silver Rain, Relax FM, 101.ru Trance, KP, Kommersant FM, Govorit Moskva, Zvezda, Mayak, Vesti FM, Radio Rossii.

---

## 🚛 6. Truck Tuning & Company Economy Guide (For Beginners)

<div align="center">

<img src="assets/ets2-tuning-garage.jpg" width="100%" alt="ETS2 Custom Fleet Garage"/>

</div>

### Per-Truck Tuning Breakdown (Expandable Spoilers)

> [!TIP]
> **Universal Keyboard Tuning Formula (Works for Any Truck):**
> **Top Engine** + **12-Speed Overdrive Gearbox with Retarder (`R`)** + **`6×4` Chassis** *(or `6×2/4` with axle lowered if `6×4` is unavailable)* + **A-Class Wet-Grip Tires** (`315/70` for cornering stability / `315/80` for top speed).

Click any truck below to view the exact recommended build (**Cabin, Chassis, Engine, Gearbox + Retarder, Tires, Suspension**):

<details>
<summary><b>🥇 1. Volvo FH Aero / Series 6 (2024) — Fastest Truck in 2026 (780 HP)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-volvo-fh-aero-en.jpg" width="100%" alt="Volvo FH Aero Blueprint"/>
</div>
<br/>

| Part | Recommended Setup | Why |
| :--- | :--- | :--- |
| **Cabin** | `Aero` / `Globetrotter XL` | Best aerodynamics above 150 km/h and panoramic windshield. |
| **Chassis** | **`6×4`** (or `4×2` for light freight) | Twin rear drive axles — maximum keyboard stability, no rollover, and no twitchy rear/mid-axle steering. |
| **Engine** | `D17 780 HP` (`d17a780`) | Highest stock horsepower and torque in ETS2. |
| **Gearbox** | `I-Shift ATO3812G R` (12-spd Overdrive + Retarder) | Hits top speed faster than 16-speed boxes; retarder brakes smoothly via `E`/`Q`. |
| **Tires** | `315/80` (Runner / Michelin) | High grip & taller rolling circumference for top-end speed. |

</details>

<details>
<summary><b>🥈 2. Scania S / R 2016 (V8) — Best Balance of Speed, Visibility & Sound (770 HP)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-scania-s-en.jpg" width="100%" alt="Scania S V8 Blueprint"/>
</div>
<br/>

| Part | Recommended Setup | Why |
| :--- | :--- | :--- |
| **Cabin** | `Highline` | Elevated seating, clean mirror placement, tons of lightbar/tuning slots. |
| **Chassis** | **`6×4`** (or `6×2/4` with axle lowered on highways) | Confident traction at 180+ km/h without rear-end twitchiness. |
| **Engine** | `DC16 V8 770 HP` (or `730 HP` at lower level) | Iconic V8 sound and Scania's highest vanilla torque & power. |
| **Gearbox** | `Opticruise G33CM R` (with Retarder) | Fast shifts with zero power drop. |
| **Tires** | `315/80` (Runner / Michelin) | Confident wet-weather grip at 25% rain. |

</details>

<details>
<summary><b>🥉 3. MAN TGX (2020) — Wide Visibility & Smooth Cruise (640 HP)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-man-tgx-en.jpg" width="100%" alt="MAN TGX 2020 Blueprint"/>
</div>
<br/>

| Part | Recommended Setup | Why |
| :--- | :--- | :--- |
| **Cabin** | `GX` (Top High Roof) | Massive windshield and clean modern digital dash. |
| **Chassis** | **`6×4`** (for stability) or `4×2` | `6×4` plants the truck on hills and corners; avoid `8×4` for everyday driving — it's too heavy. |
| **Engine** | `D38 640 HP` (`d3876_471`) | Top MAN powertrain for fast highway cruising. |
| **Gearbox** | `ZF 12AS3141TO R` (12-spd Overdrive **+ Retarder**) | Low cruising RPM and safe braking with retarder keys `E`/`Q`. |

</details>

<details>
<summary><b>🏅 4. DAF 2021 (XG / XG+) — Digital Mirrors & Comfort (530 HP)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-daf-2021-en.jpg" width="100%" alt="DAF 2021 XG+ Blueprint"/>
</div>
<br/>

| Part | Recommended Setup | Why |
| :--- | :--- | :--- |
| **Cabin** | `XG` / `XG+` | Digital mirror cams leave zero blind spots around the A-pillars. |
| **Chassis** | **`6×4`** (or `4×2`) | `6×4` delivers maximum grip and stability; `4×2` if you prefer larger fuel tanks. |
| **Engine** | `MX-13 530 HP` (`mx13_390`) | Top engine for New Generation DAF. |
| **Gearbox** | `ZF 12TX2421TD` (**+ Retarder `R` variant**) | Smooth long-haul gearbox — always pick the retarder variant for high speed. |

</details>

<details>
<summary><b>🚛 5. Volvo FH16 2012 / FH16 — Classic Heavy Power (750 HP)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-volvo-fh16-2012-en.jpg" width="100%" alt="Volvo FH16 2012 Blueprint"/>
</div>
<br/>

| Part | Recommended Setup | Why |
| :--- | :--- | :--- |
| **Cabin** | `Globetrotter XL (l2h3)` | Spacious high-roof cab with great visibility. |
| **Chassis** | **`6×4`** (or `4×2` for pure highway) | Twin drive axles hold the road and prevent tipping in high-speed corners. |
| **Engine** | `D16G 750 HP` (`d16g750`) | Top engine for classic FH16. |
| **Gearbox** | `I-Shift ATO3512D R` (`12_speed_ret_over`, `3.08` diff) | Best 12-spd Overdrive highway gearbox (use `ATO3512F R + ASO-ULC` `3.40` only for heavy haulage). |
| **Tires** | `315/80` (Runner / Michelin) | Reliable high-speed grip. |

</details>

<details>
<summary><b>🚛 6. Renault T — Agile Highway Cruiser (520 HP)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-renault-t-en.jpg" width="100%" alt="Renault T Blueprint"/>
</div>
<br/>

| Part | Recommended Setup | Why |
| :--- | :--- | :--- |
| **Cabin** | `High Sleeper` | Flat floor, high roof, clean city visibility. |
| **Chassis** | **`4×2`** (or `6×2/4 Midlift` with axle lowered on highways) | Vanilla Renault T has no `6×4` chassis: `4×2` gives top speed, `6×2/4` helps in tight yards. |
| **Engine** | `DTI 13 520 HP` (`dti13_520`) | Top Renault T powertrain. |
| **Gearbox** | `AT2612F R` (`at2612fr`, with Retarder) | 12-speed automated box with retarder. |
| **Tires** | `315/80` | Confident wet-weather braking. |

</details>

<details>
<summary><b>🚛 7. Iveco S-Way — Modern Aero Cruiser (580 HP)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-iveco-sway-en.jpg" width="100%" alt="Iveco S-Way Blueprint"/>
</div>
<br/>

| Part | Recommended Setup | Why |
| :--- | :--- | :--- |
| **Cabin** | `AS` (Active Space) | Modern aerodynamic flagship cab. |
| **Chassis** | **`4×2`** (or `6×2/4 Midlift` where available) | Vanilla Iveco S-Way has no `6×4` chassis — `4×2` gives lowest weight and fastest acceleration. |
| **Engine** | `XC13 580 HP` (`xc13_580hp`) | Top engine for S-Way. |
| **Gearbox** | `ZF 12TX2860TD` (**+ Retarder variant**) | 12-speed automatic built for fast acceleration and safe retarder braking. |
| **Tires** | `315/80` | Stable above 150 km/h. |

</details>

<details>
<summary><b>🚛 8. Mercedes-Benz Actros 2014 — German Stability (625 HP)</b></summary>

<br/>

<img src="assets/truck-actros-2014-en.jpg" width="100%" alt="Mercedes-Benz Actros 2014 Blueprint"/>

| Part | Recommended Setup | Why |
| :--- | :--- | :--- |
| **Cabin** | `GigaSpace` | Largest and tallest Actros cab. |
| **Chassis** | **`6×4`** | Twin rear drive axles for rock-solid high-speed stability and traction. |
| **Engine** | `1863 (625 HP)` (`engine_1863`) | Top Actros 2014 engine. |
| **Gearbox** | `12-spd Retarder` (`12_speed_ret`) | Dependable 12-speed box with built-in retarder. |
| **Tires** | `315/80` | Predictable cornering and stopping. |

</details>

<br/>

### 💰 How to Keep Your Company Profitable (AI Drivers & Coaches)

| Business Rule | Why It Matters |
| :--- | :--- |
| **Max Driver Skills (`10.0`)** | Focus on `Long Distance`, `High-Value`, `Fragile`, `Just-in-Time`, and `ADR` so drivers never lose money on wages or tolls. |
| **No Personal Trailers for AI** | Leaving AI trucks without specialized trailers ensures they always find profitable return cargo in both directions. |
| **Coaches DLC (2026)** | Bus/coach profits depend on `bus_experience_points`, smooth driving (passenger comfort), and sticking to the timetable. |

### One-Click Install (Windows PowerShell)

1. Close **Euro Truck Simulator 2**.
2. Open **PowerShell**, paste this command, and press **Enter** — it downloads the preset, backs up your current configs, and installs everything automatically:

```powershell
irm "https://github.com/Vektor010/ets2-config-optimizer/releases/download/v1.0.0/ETS2-Ultimate-Config-v1.0.0.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

*(Or, if you downloaded the repository manually, right-click [`install.ps1`](install.ps1) → **Run with PowerShell**.)*

> [!TIP]
> **If your profile uses Steam Cloud:** before installing, open **Edit Profile** in the game's main menu and **uncheck "Use Steam Cloud"** (otherwise Steam Cloud may overwrite your new physics and keyboard settings with the old ones). Alternatively, copy `configs/profile/` manually into `Steam\userdata\<Your_ID>\227300\remote\profiles\<Profile_ID>\`.

---

## ❓ Troubleshooting & FAQ

- **Stuttering in cities or heavy traffic:** verify `-mm_pool_size` is set to half your RAM in MB in Steam Launch Options, and `r_buffer_page_size` is `"30"`–`"60"` with `t_averaging_window_length "0"` in `config.cfg`.
- **Crashes or artifacts on DirectX 12:** change `uset r_device "dx12"` back to `uset r_device "dx11"` in `config.cfg`.
- **Truck tips over on keyboard steering:** make sure you installed `configs/profile/` (`g_truck_stability "0.85"`, `g_trailer_stability "0.85"`, `c_asteersens 2.500000`).
- **Radio stations not playing:** in the in-game Radio screen, do **not** click *"Update From Internet"* (it overwrites `live_streams.sii`). Simply pick a station from the list or cycle with `PgUp` / `PgDn`.
- **Menu & UI animations spin too fast:** with V-Sync disabled (`r_vsync "0"`) and `t_limit_fps "300"`, uncapped FPS in menus speeds up the background truck camera and UI transitions. If it bothers you, set `uset t_limit_fps` in `config.cfg` to match your monitor refresh rate (e.g., `"60"`, `"120"`, or `"144"`).

---

## 🏷️ Search Tags (Topics & SEO Keywords)

`ets2` · `euro-truck-simulator-2` · `ets2-save` · `ets2-savegame` · `ets2-save-profile` · `ets2-money-save` · `ets2-config` · `ets2-settings` · `ets2-fps` · `ets2-optimization` · `ets2-stutter-fix` · `ets2-tuning` · `ets2-physics` · `ets2-keyboard` · `ets2-radio` · `live-streams-sii` · `ets2-save-editor` · `75-percent-keyboard` · `truck-simulator` · `scs-software` · `dx12` · `dx11` · `low-end-pc` · `high-end-pc`

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ Found this useful? Hit `Star` at the top right to bookmark it and support future updates!**  
*Updates & feedback — [Telegram @nexcorepc](https://t.me/nexcorepc/)*

</div>

<p align="center">Released under the <a href="LICENSE"><b>MIT License</b></a>.</p>
