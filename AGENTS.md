# 🤖 AGENTS.md — Руководство и промпт для ИИ-агентов (ETS2 Config Optimizer)

Этот файл описывает полную техническую базу проекта **`Vektor010/ets2-config-optimizer`**: какие программы использовать, как безопасно редактировать сохранения, тюнинг, конфиги, раскладку и радиостанции в Euro Truck Simulator 2, а также как собирать релизы.

> **Важно:** перед любыми правками файлов игры **проверьте, что `eurotrucks2.exe` закрыт**, иначе игра перезапишет ваши изменения при выходе.

---

## 📋 Готовый промпт для нового ИИ-агента

Скопируйте этот блок, если запускаете новую сессию с другим ИИ:

```text
Изучи файлы AGENTS.md, AI_STYLE_PROMPTS.md, README.ru.md и README.md в репозитории.
Тебе нужно продолжать развитие проекта ETS2 Config Optimizer (без модов, для официальной версии игры):
1. Перед изменением файлов игры убедись, что eurotrucks2.exe закрыт, и сделай резервную копию.
2. Для расшифровки бинарных сохранений (game.sii / profile.sii) используй SII_Decrypt.exe, а для конфигов — UTF-8 без BOM.
3. Никогда не выдумывай внутренние .sii пути деталей (шасси, КПП, двигатели) — проверяй существующие пути в самом сейве или по Truck Simulator Wiki.
4. Для радио в live_streams.sii добавляй только проверенные живым HTTP-запросом потоки MP3 (Content-Type: audio/mpeg), без .aacp.
5. После любых правок синхронизируй конфиги, README.md, README.ru.md и пересобирай 3 архива релиза (Weak / Medium / Ultra) без личных данных.
```

---

## 🛠️ 1. Программы и инструменты, которые использовались в работе

| Инструмент | Зачем нужен | Как применять |
| :--- | :--- | :--- |
| **`SII_Decrypt.exe`** | Расшифровка зашифрованных файлов `ScsC` (`game.sii`, `profile.sii`) в читаемый текст `SiiNunit` | `SII_Decrypt.exe "<путь_к_файлу>" "<путь_к_файлу>"` — после этого файл можно править скриптом PowerShell/Python |
| **`TS-SE-Tool`** / **`truck-save-editor`** | Графическая проверка структуры сейва, отладка и сверка шаблонов | Удобно использовать как эталон, чтобы посмотреть валидные ID деталей или проверить, как игра читает профиль |
| **PowerShell / Python скрипты** | Массовое обновление автопарка, водителей, гаражей, проверка 200+ радиопотоков и сборка ZIP-релизов | Использовать `UTF-8` без BOM (`New-Object System.Text.UTF8Encoding($false)`), чтобы не ломалась кириллица |
| **GitHub CLI (`gh`)** | Публикация и обновление релизов и тегов | `gh release upload v1.0.0 --clobber ...` и `gh release edit ...` |

### Где лежат файлы ETS2 на ПК
- **Глобальные конфиги и радио:** `%USERPROFILE%\Documents\Euro Truck Simulator 2\` (`config.cfg`, `live_streams.sii`, `global_controls.sii`).
- **Локальные профили (без Steam Cloud):** `%USERPROFILE%\Documents\Euro Truck Simulator 2\profiles\<HEX_ID>\`.
- **Профили со Steam Cloud:** `C:\Program Files (x86)\Steam\userdata\<STEAM_ID>\227300\remote\profiles\<HEX_ID>\`.
  - В `config.cfg` всегда держите `uset g_save_format "2"` — тогда новые сохранения пишутся сразу в открытом текстовом виде.

---

## 💾 2. Редактирование сохранения (`game.sii` и `profile.sii`)

### Основные блоки в `game.sii`
- **Деньги и опыт:**
  - `money_account: 1999999999` — баланс компании.
  - `bus_experience_points: 200000` — опыт автобусной карьеры (Coaches DLC).
- **Города, автосалоны и кадровые агентства:**
  - Массивы `visited_cities`, `unlocked_dealers`, `unlocked_recruitments` — добавлять уникальные ID городов и обновлять счётчик длины массива.
- **Гаражи:**
  - У каждого юнита `garage` выставлять `status: 3` (максимальный размер, 5 слотов).
- **Водители и защита от вылета `0xc0000025` (`Index outside array boundaries`):**
  - При увеличении списка `drivers: N` (например, до `355`) **ОБЯЗАТЕЛЬНО** расширять до той же длины `N` три связанных массива в блоке `economy`:
    1. `driver_flags`
    2. `driver_readiness_timer`
    3. `driver_undrivable_truck_timers`
  - Если длина этих массивов останется меньше числа водителей — игра вылетит через ~1–2 минуты с ошибкой `Index outside array boundaries`!
  - Чтобы наёмные водители всегда находили обратный груз, отвязывайте от них личные прицепы (`assigned_trailer: null`).

### Правильный тюнинг тягачей (без выдуманных путей!)
- **Золотое правило:** никогда не придумывать пути `.sii` наугад. Перед заменой проверять пути в самом `game.sii` или на **Truck Simulator Wiki**:
  - **Volvo FH Aero (2024):** `l2h1_aero.sii` + `d17a780.sii` (780 л.с.) + `ato3812g_r.sii` (Overdrive + Ретардер).
  - **Scania S (2016):** топ-мотор в штатной игре `770 л.с.` (`dc16_770` при наличии в игре / `730` на ранних шаблонах) + `g33cm_r.sii`.
  - **Volvo FH16 (2012):** `d16g750.sii` + **скоростная** КПП `12_speed_ret_over.sii` (`ATO3512D R`, пара `3.08`, а **не** тяговая `ato3512f_r_aso` с парой `3.40`) + шасси `6x4a.sii`.
  - **Renault T и Iveco S-Way:** в штатной игре **нет** шасси `6x4` — ставить только `4x2` или `6x2_4_midlift`.
- **Публикация чистого профиля (`NexCorePC`):**
  - В `profile.sii` обязательно очищать личные данные (`online_user_name: ""`, `online_password: ""`, личные имена/почты) и переименовывать `profile_name` + HEX-имя папки (`4E6578436F72655043`).

---

## ⚙️ 3. Настройка графики, физики и 75% клавиатуры

### Пресеты графики (`configs/presets/`)
| Пресет | `r_device` | Масштаб (`r_scale_x` / `y`) | Зеркала (масштаб / дальность) | Трава (`g_grass_density`) | Буфер и фреймтайм |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **`config_weak.cfg`** | `dx11` | `1` / `1` (100%) | `1` / `150` | `0` | `50` / `120` / `100` |
| **`config_medium.cfg`** | `dx11` | `2` / `1` (200%) | `1` / `200` | `0` | `50` / `120` / `100` |
| **`config_ultra.cfg`** | `dx12` | `2` / `1` (200%) | `2` / `250` | `0` | `50` / `120` / `100` |

### Физика и 75% клавиатура (`configs/profile/`)
- **Физика под 180+ км/ч:** `g_truck_stability "1.0"`, `g_trailer_stability "1.0"`, `g_suspension_stiffness "0.9"`, `g_cabin_suspension_stiffness "0.65"`, `g_driveshaft_torque "0.05"`, `g_brake_intensity "1.6"`.
- **Плавный руль:** `c_rsteersens 0.250000`, `c_steer_func 0.550000`, `c_asteersens 3.000000`.
- **Разделение модификаторов в `controls.sii`:**
  - Чтобы комбинации `Shift + ...` не вызывали одиночное действие, на базовую кнопку обязательно вешать `modifier(no_modifier, ...)`:
    - `engine`: `modifier(no_modifier, keyboard.r?0)` / `radio`: `modifier(shift_only, keyboard.r?0)`
    - `lwinopen/close`: `modifier(no_modifier, keyboard.home/end?0)` / `rwinopen/close`: `modifier(shift_only, keyboard.home/end?0)`
    - `radioprev/next`: `modifier(no_modifier, keyboard.pgup/pgdn?0)` / `radioup/down`: `modifier(shift_only, keyboard.pgup/pgdn?0)`
    - `retarderdown`: `modifier(no_modifier, keyboard.q?0)` / `quick_chat`: `modifier(shift_only, keyboard.y?0)`
    - `chat_act`: `keyboard.backslash?0` (`\`) / `radiotoggle`: `keyboard.del?0` (`Del`)
  - Стрелки (`larrow`, `rarrow`, `uarrow`, `darrow`) оставлять **только** для свободной камеры и пневмоподвески (`Ctrl`/`Alt`), убрав их с `dsteerleft`/`dsteerright`/`dforward`/`dbackward`.

---

## 📻 4. Проверка радиостанций (`configs/global/live_streams.sii`)

- Аудиодвижок FMOD в ETS2 ненадёжно воспроизводит `.aacp` (`audio/aac`) и часть HTTPS-редиректов.
- Перед добавлением любой станции проверяйте поток PowerShell-запросом (`GET`, таймаут 2.5–3.5 сек) и оставляйте **только прямые `http://` ссылки с `Content-Type: audio/mpeg` (MP3)** и реальными байтами аудио в ответе.
- Обновляйте счётчик `stream_data: N` в шапке файла.

---

## 📦 5. Сборка и публикация релиза

1. Синхронизируйте изменения в `configs/`, `README.md` и `README.ru.md`, затем сделайте `git commit` и `git push`.
2. Соберите 3 архива (`ETS2-NexCorePC-1-Weak-PC.zip`, `ETS2-NexCorePC-2-Medium-PC.zip`, `ETS2-NexCorePC-3-Ultra-PC.zip`), в каждом:
   - `profiles/4E6578436F72655043/` (чистый профиль + `game.sii` + `controls.sii` + `config.cfg` + `config_local.cfg`)
   - `config.cfg` (соответствующий пресет из `configs/presets/`)
   - `live_streams.sii`, `global_controls.sii`, `install.ps1`
3. Залейте архивы в релиз (`gh release upload <tag> --clobber ...`) и обновите описание релиза на двух языках (EN + RU).
