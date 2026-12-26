<div align="center">

<img src="assets/ets2-banner.jpg" width="100%" alt="ETS2 Ultimate Config — NexCore PC Edition"/>

# ⚡ ETS2 Ultimate Config // NexCore PC Edition

**Универсальная настройка Euro Truck Simulator 2 без модов — для любого ПК**  
*Пресеты под 16 / 32 / 64 ГБ ОЗУ и любую видеокарту, максимальная дальность прорисовки, физика под 180+ км/ч на клавиатуре, раскладка для 75% клавиатуры, баланс звука и 38 рабочих радиостанций.*

<br/>

[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README.md)
[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.ru.md)
[![Release](https://img.shields.io/github/v/release/Vektor010/ets2-config-optimizer?style=for-the-badge&color=43D9A3&labelColor=080D18)](https://github.com/Vektor010/ets2-config-optimizer/releases/latest)
[![ETS2](https://img.shields.io/badge/ETS2-Zero_Mod_Preset-568CFF?style=for-the-badge&labelColor=080D18)](#-быстрый-запуск-одной-командой)
[![License: MIT](https://img.shields.io/badge/License-MIT-568CFF?style=for-the-badge&labelColor=080D18)](LICENSE)

</div>

---

## 🚀 Быстрый запуск (одной командой — выберите ваш ПК)

В каждом релизе уже лежит **готовый очищенный профиль `NexCorePC`** (389 городов, 237 гаражей, 355 водителей, `1.99 млрд`, парк с ретардерами), **38 радиостанций** и **раскладка под 75% клавиатуру** — отличаются только настройки графики и стриминга под мощность вашего ПК.

Закройте **Euro Truck Simulator 2**, откройте **PowerShell** (`Win + X` → *Терминал*) и вставьте команду под ваш ПК *(скрипт сам сделает бэкап ваших старых файлов)*:

- **1️⃣ Слабый / Средний ПК (16 ГБ ОЗУ, FullHD, 100% масштаб, DX11):**
```powershell
irm "https://github.com/Vektor010/ets2-config-optimizer/releases/download/v1.0.0/ETS2-NexCorePC-1-Weak-PC.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

- **2️⃣ Средний / Игровой ПК (32 ГБ ОЗУ, 2K, 200% масштаб, DX11):**
```powershell
irm "https://github.com/Vektor010/ets2-config-optimizer/releases/download/v1.0.0/ETS2-NexCorePC-2-Medium-PC.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

- **3️⃣ Мощный / Топовый ПК (64 ГБ ОЗУ, 2K/4K, 400% масштаб, дальность 600, DX12):**
```powershell
irm "https://github.com/Vektor010/ets2-config-optimizer/releases/download/v1.0.0/ETS2-NexCorePC-3-Ultra-PC.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

---

<div align="center">

### 📊 Обзор нейроИИ-настройки профиля и физики

<img src="assets/ets2-gameplay-hud-ru.jpg" width="100%" alt="ETS2 Настройки физики и графики"/>

</div>

---

## 📁 Структура репозитория

```text
ets2-config-optimizer/
├── README.md                          # Английская документация
├── README.ru.md                       # Русская документация (этот файл)
├── LICENSE                            # Лицензия MIT
├── install.ps1                        # Автоустановка конфигов в 1 клик (с автобэкапом)
├── assets/
│   ├── ets2-banner.jpg                # НейроИИ-обложка
│   ├── ets2-gameplay-hud.jpg          # НейроИИ-инфографика настроек физики и графики
│   ├── ets2-keyboard-75.jpg           # НейроИИ-схема раскладки 75% клавиатуры
│   └── ets2-tuning-garage.jpg         # НейроИИ-арт автопарка в гараже
└── configs/
    ├── global/
    │   ├── config.cfg                 # Графика, DX12, дальность, буфер 64 ГБ, конвой 128
    │   ├── live_streams.sii           # 38 проверенных онлайн-радиостанций
    │   └── global_controls.sii        # Глобальные параметры ввода
    └── profile/
        ├── config.cfg                 # Физика, бодрая АКПП, дождь 25%, доход 2.0
        ├── config_local.cfg           # Тормоз 1.6, звук мотора/турбины/радио
        └── controls.sii               # Раскладка 75% клавиатуры (без Numpad)
```

---

## 🛫 1. Параметры запуска Steam (для любого ПК: 16 / 32 / 64 ГБ ОЗУ)

Откройте **Steam → Euro Truck Simulator 2 → Свойства → Общие → Параметры запуска** и вставьте строку под вашу оперативную память:

| Объём ОЗУ | Готовая строка запуска | Буфер подгрузки (`r_buffer_page_size`) |
| :--- | :--- | :---: |
| **16 ГБ ОЗУ** *(средний ПК)* | `-nointro -mm_pool_size 8000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` | `"30"` |
| **32 ГБ ОЗУ** *(игровой ПК)* | `-nointro -mm_pool_size 16000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` | `"40"`–`"50"` |
| **64 ГБ ОЗУ** *(топовый ПК)* | `-nointro -mm_pool_size 32000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` | `"60"` |

> [!IMPORTANT]
> При использовании экспериментального **DirectX 12** (`r_device "dx12"`) **не вписывайте** `-rdevice dx11` в параметры запуска Steam, иначе Steam принудительно вернёт DX11. Для старых видеокарт или тяжёлых модов самым стабильным остаётся `"dx11"`.

---

## 🎨 2. Графика, плавность и дальность прорисовки (`configs/global/config.cfg`)

В готовом `config.cfg` включён максимум (**масштаб 400%**, дальность `600`). Подберите эти 4 строки под мощность вашей видеокарты:

| Уровень ПК | Масштаб (`r_scale_x` / `r_scale_y`) | Дальность зеркал (`r_mirror_view_distance`) | Дальность деталей (`g_lod_factor_*`) | Буфер (`r_buffer_page_size`) |
| :--- | :---: | :---: | :---: | :---: |
| **16 ГБ / Средняя GPU (FullHD)** | `"1"` / `"1"` (**100%**) или `"1"` / `"2"` (**200%**) | `"200"`–`"300"` | `"1.0"` | `"30"` |
| **32 ГБ / Предтоп GPU (2K)** | `"1"` / `"2"` (**200%**) или `"1.5"` / `"2"` (**300%**) | `"400"` | `"1.5"` | `"40"`–`"50"` |
| **64 ГБ / Топовая GPU (2K/4K)** | `"2"` / `"2"` (**400%**) | `"600"` | `"2.0"` | `"60"` |

### Полный список параметров:

---

## 🎨 2. Графика, плавность и дальность прорисовки (`configs/global/config.cfg`)

| Параметр | Значение | Назначение (простыми словами) |
| :--- | :---: | :--- |
| `r_device` | `"dx12"` | Экспериментальный DirectX 12 (SM60). При вылетах переключите обратно на `"dx11"`. |
| `r_buffer_page_size` | `"60"` | Увеличенный буфер стриминга — убирает микрофризы в городах и конвоях. |
| `t_averaging_window_length` | `"0"` | Отключает сглаживание счётчика кадров — делает фреймтайм ровнее. |
| `r_scale_x` / `r_scale_y` | `"2"` / `"2"` | Масштаб рендера **400%** — кристальная чёткость на 2K-мониторе. |
| `r_mirror_view_distance` | `"600"` | Увеличенная дальность прорисовки в зеркалах (стандарт `400`). |
| `g_lod_factor_traffic` | `"2.0"` | Машины трафика остаются детализированными на большой дистанции. |
| `g_lod_factor_parked` | `"2.0"` | Припаркованные авто не превращаются в угловатые коробки вдалеке. |
| `g_lod_factor_pedestrian` | `"2.0"` | Увеличенная дальность видимости пешеходов. |
| `g_light_distance_factor` / `g_light_span_factor` | `"2"` / `"2"` | Фары, фонари и светофоры видны в 2 раза дальше. |
| `r_color_saturation` | `"1.12"` | Более сочная и контрастная картинка без потери FPS. |
| `r_dof` / `g_bloom` | `"0"` / `"0.35"` | Отключено размытие вдали и убран лишний засвет от фар. |
| `r_vsync` | `"0"` | Минимальная задержка ввода (ограничитель кадров `300`). |
| `g_traffic` | `"3.0"` | Плотный и живой трафик на трассах. |
| `g_developer` / `g_console` | `"1"` / `"1"` | Консоль разработчика (`~` / `ё`) и свободная камера (`0`, телепорт `F9`). |
| `g_convoy_allow_load` / `g_max_convoy_size` | `"1"` / `"128"` | Поддержка конвоев до 128 игроков. |
| `g_save_format` | `"2"` | Новые сохранения пишутся в открытом текстовом формате. |

---

## ⚙️ 3. Физика, геймплей и помощники (`configs/profile/`)

Конфигурация заточена под **скоростную езду (150–180+ км/ч) с клавиатуры**:

| Категория | Параметры | Как работает на деле |
| :--- | :--- | :--- |
| **Тормоза** | `g_brake_intensity "1.6"` | Мощное торможение перед светофорами на высокой скорости. |
| **Устойчивость** | `g_truck_stability "0.85"`, `g_trailer_stability "0.85"` | Держит тягач и прицеп в поворотах без переворотов от резких нажатий `A`/`D`. |
| **Подвеска** | `g_suspension_stiffness "0.85"`, `g_cabin_suspension_stiffness "0.5"`, `g_driveshaft_torque "0.05"` | Собранная подвеска без лишней раскачки на скорости. |
| **Разгон АКПП** | `g_adaptive_shift "1.0"` | Максимально бодрый режим Power — крутит передачи при полном газе `W`. |
| **База для клавиатуры** | `g_abs "1"`, `g_anti_slip "1"`, `g_hill_brake_assist "1"` | Тормозит без блокировки колёс, стартует без шлифовки на `780 л.с.`, не катится в горку. |
| **Удобство** | `g_blinker_auto_off "1"`, `g_engine_start_auto "1"`, `g_cam_steering "0"` | Автоотключение поворотников, автозапуск от газа, фиксированная камера. |
| **Отключены «няньки»** | `g_lane_assistant "0"`, `g_emergency_brake "0"`, `g_acc "0.0"`, `g_blind_spot "0"`, `g_speed_warning "0"` | Никаких автоподруливаний, внезапных автотормозов и пищалок скорости. |
| **Мир и экономика** | `g_use_speed_limiter "0"`, `g_police "0"`, `g_fatigue "0"`, `g_bad_weather_factor "0.25"`, `g_detours "0.25"`, `g_income_factor "2.0"` | Без ограничителя, штрафов и усталости; дождь `25%`, редкие объезды, доход `×2`. |

---

## ⌨️ 4. Раскладка под 75% клавиатуру (`configs/profile/controls.sii`)

<div align="center">

<img src="assets/ets2-keyboard-75-ru.jpg" width="100%" alt="Раскладка 75% клавиатуры для ETS2"/>

</div>

Чувствительность руля: `c_rsteersens 0.55`, нелинейность: `c_asteersens 2.50`.

| Действие | Клавиша | Действие | Клавиша |
| :--- | :---: | :--- | :---: |
| Газ / Тормоз / Руль | **`W`** **`S`** **`A`** **`D`** | Завести / заглушить мотор | **`R`** |
| Ретардер (`+` / `−`) | **`E`** / **`Q`** | Прицеп / ось шасси | **`T`** / **`U`** |
| Круиз (`Вкл` / `+5` / `-5`) | **`C`** / **`=`** / **`-`** | Радио (`Окно` / `Станции`) | **`Shift + R`** / **`PgUp`**, **`PgDn`** |
| Левое окно | **`Home`** / **`End`** | Правое окно | **`Shift + Home`** / **`Shift + End`** |
| Пневма (перед / зад / сброс) | **`Ctrl + ↑/↓`** / **`Alt + ↑/↓`** / **`Ctrl + End`** | Ручник / Аварийка / Моторный тормоз | **`Space`** / **`F`** / **`B`** |
| Фары / Дальний / Дворники | **`L`** / **`K`** / **`P`** | Свободная камера (`0`) и телепорт | **Стрелки `↑` `↓` `←` `→`**, **`F9`** |

---

## 🔊 5. Звук и 38 радиостанций (`config_local.cfg` + `live_streams.sii`)

- **Громкость в кабине:** двигатель `0.50`, турбина `0.55`, выхлоп `0.45`, радио `0.50`.
- **38 проверенных онлайн-радиостанций** (`configs/global/live_streams.sii`): Europa Plus, Русское Радио, Дорожное радио, Hit FM, Monte Carlo, Ретро ФМ, Супердискотека 90-х, Record 80-х, Record 00-х, Record Russian Mix, Radio Record, DFM, Record Megamix, Record Club, Record Deep, Record Trancemission, Record Future Bass, Record Dubstep, Record Trap, Record Phonk, Пиратская Станция, Record Pump, Record Гоп FM, Наше Радио, Наше Радио / Рок, Radio Maximum, Radio Ultra, Record Rock, Record Synthwave, Record Lo-Fi, Record Chill House, Record Медляк FM, Radio Jazz, Радио Шансон, TruckersFM, Simulator Radio, Комсомольская Правда, Коммерсантъ FM.

---

## 🚛 6. Подробный гайд по тюнингу тягачей и бизнесу (для новичков)

<div align="center">

<img src="assets/ets2-tuning-garage.jpg" width="100%" alt="ETS2 Custom Fleet Garage"/>

</div>

### Какую машину выбрать и что ставить на СТО (разбор по моделям под спойлером)

Нажми на любую модель ниже, чтобы увидеть готовую сборку — **кабина, шасси, двигатель, КПП, шины и подвеска**:

<details>
<summary><b>🥇 1. Volvo FH Aero / Series 6 (2024) — Самый быстрый тягач 2026 года (780 л.с.)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-volvo-fh-aero.jpg" width="100%" alt="Volvo FH Aero Blueprint"/>
</div>
<br/>

| Узел | Что ставить | Зачем это нужно |
| :--- | :--- | :--- |
| **Кабина** | `Aero` / `Globetrotter XL` | Лучшая аэродинамика на 150–180 км/ч + панорамное стекло. |
| **Шасси** | **`4×2`** | Минимальный вес, самый быстрый разгон и максимальная поворотливость. |
| **Двигатель** | `D17 780 л.с.` (`d17a780`) | Абсолютный рекорд мощности и крутящего момента в штатной игре. |
| **КПП** | `I-Shift ATO3812G R` (12-ст. Overdrive + Ретардер) | Быстрее набирает максималку на трассе, ретардер плавно гасит скорость клавишами `E`/`Q`. |
| **Колёса / Шины** | Перед/Зад: `315/80` (Runner / Michelin с высоким профилем) | Лучшее сцепление на скорости и чуть более высокий потолок скорости. |
| **Подвеска** | Жёсткость `0.85`, стабильность `0.85` | На 170+ км/ч не кренится и не переворачивается в поворотах. |

</details>

<details>
<summary><b>🥈 2. Scania S / R 2016 (V8) — Лучший баланс скорости, обзора и звука (730–770 л.с.)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-scania-s.jpg" width="100%" alt="Scania S V8 Blueprint"/>
</div>
<br/>

| Узел | Что ставить | Зачем это нужно |
| :--- | :--- | :--- |
| **Кабина** | `Highline` | Высокая посадка, отличный обзор в боковые зеркала, много слотов под свет и дуги. |
| **Шасси** | **`4×2`** (или `6×2/4 Midlift` с поднятой осью) | Лёгкое, острая реакция на руль, с поднятой осью рулится почти как `4×2`. |
| **Двигатель** | `DC16 V8 730 л.с.` (или `770 л.с.`) | Фирменный сочный звук V8 и уверенная тяга на подъёмах. |
| **КПП** | `Opticruise G33CM R` (с ретардером) | Очень быстрые переключения передач без провалов тяги. |
| **Колёса / Шины** | `315/80` (Runner / Michelin) | Отличный держак на мокром асфальте при дожде `25%`. |
| **Подвеска** | Жёсткость `0.85`, стабильность `0.85` | Чётко держит траекторию на затяжных дугах. |

</details>

<details>
<summary><b>🥉 3. MAN TGX (2020) — Комфортная кабина GX и стабильность (640 л.с.)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-man-tgx.jpg" width="100%" alt="MAN TGX 2020 Blueprint"/>
</div>
<br/>

| Узел | Что ставить | Зачем это нужно |
| :--- | :--- | :--- |
| **Кабина** | `GX` (Топовая высокая) | Огромное лобовое стекло и одна из лучших приборок в игре. |
| **Шасси** | **`4×2`** (для трассы) или `6×2` | Не бери `8×4` на каждый день — оно тяжёлое и плохо поворачивает. |
| **Двигатель** | `D38 640 л.с.` (`d3876_471`) | Топовый мотор линейки MAN — легко тянет любые стандартные грузы. |
| **КПП** | `ZF 12AS3141TO` (12-ст. Overdrive; на СТО выбери версию с ретардером `R`) | Низкие обороты на крейсерской скорости и уверенный разгон. |
| **Колёса / Шины** | `315/80` | Стабильность на высокой скорости и предсказуемое торможение. |

</details>

<details>
<summary><b>🏅 4. DAF 2021 (XG / XG+) — Максимальный обзор и мягкость хода (530 л.с.)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-daf-2021.jpg" width="100%" alt="DAF 2021 XG+ Blueprint"/>
</div>
<br/>

| Узел | Что ставить | Зачем это нужно |
| :--- | :--- | :--- |
| **Кабина** | `XG` / `XG+` | Цифровые зеркала-камеры (не перекрывают обзор!) и огромный салон. |
| **Шасси** | **`4×2`** | Самый экономичный и послушный вариант для клавиатуры. |
| **Двигатель** | `MX-13 530 л.с.` (`mx13_390`) | Максимальный мотор для нового поколения DAF. |
| **КПП** | `ZF 12TX2421TD` (на СТО можно переключить на версию с ретардером `R`) | Плавная коробка под дальние рейсы. |
| **Колёса / Шины** | `315/80` | Тихий и мягкий ход по европейским автобанам. |

</details>

<details>
<summary><b>🚛 5. Volvo FH16 2012 / FH16 — Классическая мощь (750 л.с.)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-volvo-fh16-2012.jpg" width="100%" alt="Volvo FH16 2012 Blueprint"/>
</div>
<br/>

| Узел | Что ставить | Зачем это нужно |
| :--- | :--- | :--- |
| **Кабина** | `Globetrotter XL (l2h3)` | Высокая просторная кабина с отличным обзором. |
| **Шасси** | **`4×2`** (или `6×2 Taglift`) | `4×2` даёт максимальную скорость, `Taglift` с поднятой осью — манёвренность. |
| **Двигатель** | `D16G 750 л.с.` (`d16g750`) | Топовый мотор классической линейки FH16. |
| **КПП** | `12-ст. Overdrive + Ретардер` (`12_speed_ret_over` / `ato3512f_r_aso`) | Быстрый разгон до максималки и плавный ретардер на `E`/`Q`. |
| **Колёса / Шины** | `315/80` (Runner / Michelin) | Отличный зацеп на высокой скорости. |

</details>

<details>
<summary><b>🇫🇷 6. Renault T — Лёгкий и манёвренный крейсер (520 л.с.)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-renault-t.jpg" width="100%" alt="Renault T Blueprint"/>
</div>
<br/>

| Узел | Что ставить | Зачем это нужно |
| :--- | :--- | :--- |
| **Кабина** | `High Sleeper` | Ровный пол и высокий потолок, отличный обзор в городе. |
| **Шасси** | **`4×2`** (или `6×2/4 Midlift`) | Очень послушное шасси при управлении с клавиатуры. |
| **Двигатель** | `DTI 13 520 л.с.` (`dti13_520`) | Самый мощный мотор Renault T. |
| **КПП** | `AT2612F R` (`at2612fr`, с ретардером) | 12-ступенчатая коробка с ретардером. |
| **Колёса / Шины** | `315/80` | Стабильное торможение и держак в дождь. |

</details>

<details>
<summary><b>🇮🇹 7. Iveco S-Way — Современный аеро-тягач (580 л.с.)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-iveco-sway.jpg" width="100%" alt="Iveco S-Way Blueprint"/>
</div>
<br/>

| Узел | Что ставить | Зачем это нужно |
| :--- | :--- | :--- |
| **Кабина** | `AS` (Active Space) | Современная топовая кабина с низким сопротивлением воздуху. |
| **Шасси** | **`4×2`** | Минимальный вес и лёгкая рулёжка на трассе. |
| **Двигатель** | `XC13 580 л.с.` (`xc13_580hp`) | Максимальный мотор для S-Way. |
| **КПП** | `ZF 12TX2860TD` (на СТО можно выбрать версию с ретардером) | 12-ступенчатая автоматическая коробка под быстрый разгон. |
| **Колёса / Шины** | `315/80` | Уверенное поведение на 150+ км/ч. |

</details>

<details>
<summary><b>⭐ 8. Mercedes-Benz Actros 2014 — Немецкая стабильность (625 л.с.)</b></summary>

<br/>
<div align="center">
<img src="assets/truck-actros-2014.jpg" width="100%" alt="Mercedes-Benz Actros 2014 Blueprint"/>
</div>
<br/>

| Узел | Что ставить | Зачем это нужно |
| :--- | :--- | :--- |
| **Кабина** | `GigaSpace` | Самая высокая и просторная кабина Actros. |
| **Шасси** | **`4×2`** | Оптимально для быстрой езды без лишнего веса. |
| **Двигатель** | `1863 (625 л.с.)` (`engine_1863`) | Топовый двигатель линейки Actros 2014. |
| **КПП** | `12-ст. с ретардером` (`12_speed_ret`) | Надёжная 12-ступенчатая коробка со встроенным ретардером. |
| **Колёса / Шины** | `315/80` | Предсказуемое торможение и устойчивость. |

</details>

<br/>

### 💰 Как сделать, чтобы компания всегда приносила прибыль (плюс)

| Правило бизнеса | Что даёт на деле |
| :--- | :--- |
| **Навыки водителей `10.0`** | Максимальные `Дальние дистанции`, `ADR`, `Хрупкие`, `Ценные` и `Срочные грузы` выводят каждого водителя в стабильный миллионный плюс. |
| **Без привязки личных прицепов к ИИ** | Без жёстко привязанного прицепа водитель всегда находит обратный груз и не едет порожняком. |
| **Автобусы (`Coaches DLC` 2026)** | Доход зависит от опыта автобусной карьеры, точности по расписанию и плавности езды (комфорта пассажиров). |

### Установка в 1 клик (Windows PowerShell)

1. Закройте игру **Euro Truck Simulator 2**.
2. Откройте **PowerShell** (`Win + X` → *Терминал*), вставьте команду и нажмите **Enter** — она скачает конфиги, сделает бэкап ваших старых файлов и всё установит:

```powershell
irm "https://github.com/Vektor010/ets2-config-optimizer/releases/download/v1.0.0/ETS2-Ultimate-Config-v1.0.0.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

*(Либо, если вы скачали репозиторий вручную, нажмите правой кнопкой по [`install.ps1`](install.ps1) → **Выполнить с помощью PowerShell**.)*

> [!TIP]
> **Если у вас включён Steam Cloud для профиля:** перед установкой зайдите в **Изменить профиль** в главном меню игры и **снимите галочку «Использовать Steam Cloud»** (иначе облако Steam может перезаписать ваши настройки физики и клавиатуры обратно на старые). После установки можно оставить её выключенной или скопировать файлы из `configs/profile/` вручную в `Steam\userdata\<Ваш_ID>\227300\remote\profiles\<ID_профиля>\`.

---

## ❓ Решение частых проблем (FAQ)

- **Микрофризы в городах и при встрече с трафиком:** проверьте, что в Steam прописан `-mm_pool_size` (половина вашей ОЗУ в МБ), а в `config.cfg` выставлено `r_buffer_page_size "30"`–`"60"` и `t_averaging_window_length "0"`.
- **Игра вылетает или мерцает на DirectX 12:** в `configs/global/config.cfg` поменяйте `uset r_device "dx12"` обратно на `uset r_device "dx11"`.
- **Тягач переворачивается в поворотах на клавиатуре:** убедитесь, что скопированы файлы из `configs/profile/` (`g_truck_stability "0.85"`, `g_trailer_stability "0.85"`, `c_asteersens 2.500000`).
- **Не играют новые радиостанции:** в окне радио в игре **не нажимайте** «Обновить из интернета» (это затрёт `live_streams.sii`). Просто выберите станцию из уже загруженного списка или листайте `PgUp` / `PgDn`.

---

## 🏷️ Теги для поиска (Topics & SEO Keywords)

`ets2` · `euro-truck-simulator-2` · `ets2-config` · `ets2-settings` · `ets2-fps` · `ets2-optimization` · `ets2-stutter-fix` · `ets2-tuning` · `ets2-physics` · `ets2-keyboard` · `ets2-radio` · `live-streams-sii` · `ets2-save-editor` · `75-percent-keyboard` · `truck-simulator` · `scs-software` · `dx12` · `dx11` · `low-end-pc` · `high-end-pc` · `настройка-ets2` · `оптимизация-ets2` · `фпс-ets2` · `радио-ets2` · `тюнинг-ets2` · `физика-ets2` · `конфиг-ets2`

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ Если сборка помогла — поставь [Star](https://github.com/Vektor010/ets2-config-optimizer/stargazers) и заглядывай в [Telegram](https://t.me/nexcorepc/)!**

</div>

<p align="center">Распространяется под лицензией <a href="LICENSE"><b>MIT License</b></a>.</p>
