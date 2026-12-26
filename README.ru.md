<div align="center">

<img src="assets/ets2-banner.jpg" width="100%" alt="ETS2 Ultimate Config — NexCore PC Edition"/>

# ⚡ ETS2 Ultimate Config // NexCore PC Edition

**Полная настройка Euro Truck Simulator 2 (v1.62.4.2) без модов**  
*Дальность и стриминг под 64 ГБ ОЗУ + RTX 5080, физика под 180+ км/ч на клавиатуре, раскладка для 75% клавиатуры, баланс звука и 38 рабочих радиостанций.*

<br/>

[![English](https://img.shields.io/badge/Language-English-42DDF5?style=for-the-badge&labelColor=080D18)](README.md)
[![Русский](https://img.shields.io/badge/Язык-Русский-A78BFA?style=for-the-badge&labelColor=080D18)](README.ru.md)
[![Release](https://img.shields.io/github/v/release/Vektor010/ets2-ultimate-guide?style=for-the-badge&color=43D9A3&labelColor=080D18)](https://github.com/Vektor010/ets2-ultimate-guide/releases/latest)
[![ETS2](https://img.shields.io/badge/ETS2-v1.62.4.2-568CFF?style=for-the-badge&labelColor=080D18)](#-быстрый-запуск-одной-командой)
[![License: MIT](https://img.shields.io/badge/License-MIT-568CFF?style=for-the-badge&labelColor=080D18)](LICENSE)

</div>

---

## 🚀 Быстрый запуск (одной командой)

Закройте **Euro Truck Simulator 2**, откройте **PowerShell**, вставьте эту строку и нажмите **Enter** — она скачает **`v1.0.0`**, автоматически сделает резервную копию ваших старых файлов и установит готовый пресет:

```powershell
irm "https://github.com/Vektor010/ets2-ultimate-guide/releases/download/v1.0.0/ETS2-Ultimate-Config-v1.0.0.zip" -OutFile "$env:TEMP\ets2.zip"; Expand-Archive "$env:TEMP\ets2.zip" "$env:TEMP\ets2-cfg" -Force; powershell -ExecutionPolicy Bypass -File "$env:TEMP\ets2-cfg\install.ps1"
```

---

<div align="center">

### 📊 Обзор нейроИИ-настройки профиля и физики

<img src="assets/ets2-gameplay-hud-ru.jpg" width="100%" alt="ETS2 Настройки физики и графики"/>

</div>

---

## 📁 Структура репозитория

```text
ets2-ultimate-guide/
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

## 🛫 1. Параметры запуска Steam

Откройте **Steam → Euro Truck Simulator 2 → Свойства → Общие → Параметры запуска** и вставьте строку под вашу оперативную память:

| Объём ОЗУ | Готовая строка запуска |
| :--- | :--- |
| **64 ГБ ОЗУ** *(база)* | `-nointro -mm_pool_size 32000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` |
| **32 ГБ ОЗУ** | `-nointro -mm_pool_size 16000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` |
| **16 ГБ ОЗУ** | `-nointro -mm_pool_size 8000 -mm_max_resource_size 90 -mm_max_tmp_buffers_size 1000` |

> [!IMPORTANT]
> При использовании экспериментального **DirectX 12** (`r_device "dx12"`) **не вписывайте** `-rdevice dx11` в параметры запуска Steam, иначе Steam принудительно вернёт DX11.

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

### Как правильно тюнинговать тягач под скорость и управляемость
1. **Выбор шасси (`4×2` против `6×2` и `8×4`):**
   - **`4×2`** — самое лёгкое и короткое шасси. Даёт лучший разгон, самую острую рулёжку в поворотах и максимальную скорость (`170–180+ км/ч` без ограничителя).
   - **`6×2 Taglift / Midlift`** — универсальный вариант: с поднятой осью рулится почти как `4×2`, а при тяжёлом грузе даёт дополнительную устойчивость.
   - **`8×4` / `6×4`** — нужно **только** для сверхтяжёлых грузов (*Special Transport*). На обычной трассе они тяжёлые и плохо поворачивают.
2. **Двигатель, КПП и ретардер:**
   - **Топ-модели 2026 года:** **Volvo FH 2024 (`780 л.с.`)**, **Volvo FH16 (`750 л.с.`)** и **Scania S (`730–770 л.с. V8`)**.
   - **12-ступенчатая КПП с овердрайвом (`Overdrive` / `TO`):** разгоняется до максималки быстрее, чем 16-ступенчатые коробки (те созданы под тяжёлые подъёмы и тратят время на лишние переключения).
   - **Ретардер (`R` в названии КПП):** не добавляет веса и не режет скорость, но позволяет плавно сбрасывать скорость со `160+ км/ч` клавишами `E` / `Q` без перегрева тормозов и заноса.
3. **Как сделать, чтобы компания всегда приносила прибыль (плюс):**
   - **Навыки водителей:** максимальные `Дальние дистанции`, `ADR`, `Хрупкие`, `Ценные` и `Срочные грузы` выводят каждого водителя в стабильный миллионный плюс.
   - **Не привязывайте личные прицепы к ИИ-водителям:** без жёстко привязанного прицепа водитель всегда находит обратный груз и не едет порожняком.
   - **Новая система автобусов (`Coaches DLC` 2026):** доход зависит от опыта автобусной карьеры, точности по расписанию и плавности езды (комфорта пассажиров).

### Установка в 1 клик (Windows PowerShell)

---

## 🏷️ Теги для поиска (Topics)

`ets2` · `euro-truck-simulator-2` · `ets2-config` · `ets2-tuning` · `ets2-radio` · `75-percent-keyboard` · `gaming-tweaks` · `powershell` · `dx12` · `64gb-ram`

---

<div align="center">

[![Telegram](https://img.shields.io/badge/Telegram-%40nexcorepc-080D18?style=for-the-badge&logo=telegram&logoColor=42DDF5)](https://t.me/nexcorepc/)
[![YouTube](https://img.shields.io/badge/YouTube-%40Skylake159-080D18?style=for-the-badge&logo=youtube&logoColor=FF2E93)](https://www.youtube.com/@Skylake159/videos)
[![Steam](https://img.shields.io/badge/Steam-159rus-080D18?style=for-the-badge&logo=steam&logoColor=A78BFA)](https://steamcommunity.com/id/159rus/)
[![GitHub](https://img.shields.io/badge/GitHub-Vektor010-080D18?style=for-the-badge&logo=github&logoColor=42DDF5)](https://github.com/Vektor010)

**⭐ Если сборка помогла — поставь [Star](https://github.com/Vektor010/ets2-ultimate-guide/stargazers) и заглядывай в [Telegram](https://t.me/nexcorepc/)!**

</div>

<p align="center">Распространяется под лицензией <a href="LICENSE"><b>MIT License</b></a>.</p>
