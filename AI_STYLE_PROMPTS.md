<div align="center">

# 🎨 AI Style & Prompt Guide // NexCore PC Cyber-HUD

**Готовые промты для нейросетей, чтобы любой новый ИИ воспроизводил единый стиль репозиториев Vektor010 / NexCore PC**

<br/>

<img src="https://img.shields.io/badge/Palette-%230d1117_Dark_Slate-000000?style=for-the-badge&logoColor=00F5FF" alt="Palette">
<img src="https://img.shields.io/badge/Accent-%2300F5FF_Cyan-000000?style=for-the-badge&logoColor=00F5FF" alt="Cyan">
<img src="https://img.shields.io/badge/Accent-%23FF00E5_Magenta-000000?style=for-the-badge&logoColor=FF00E5" alt="Magenta">
<img src="https://img.shields.io/badge/Format-16%3A9_Widescreen-000000?style=for-the-badge&logoColor=00F5FF" alt="Format">

</div>

---

## 🧠 Формула стиля (что нужно передавать любому ИИ)

Чтобы картинки в любом новом проекте выглядели как одна целая серия:

1. **Единый фон:** `dark cyber-slate background (#0d1117)` с тонкой технической сеткой.
2. **Три фирменных неона:** циановый `#00F5FF`, пурпурный/маджента `#FF00E5` и янтарный/оранжевый `#F59E0B`.
3. **Формат и единые плашки:** всегда `16:9 widescreen`. Все сноски на чертежах обязательно заключаются в **тёмные полупрозрачные скруглённые HUD-плашки (`#111822`) с тонкой неоновой рамкой/уголками** (никакого «голого» текста поверх сетки).
4. **Чистая кириллица без «каши»:** все русские надписи бери в **двойные кавычки**, делай по **2–4 слова** на блок и добавляй в конец промта:
   `sharp readable Russian Cyrillic text, no garbled letters`.
5. **Обязательно 2 языковые версии (`-ru.jpg` и `-en.jpg`):** любые картинки с текстом (инфографика, клавиатура, чертежи со стрелками) генерируй в двух экземплярах — на русском для `README.ru.md` и на английском для `README.md`, чтобы иностранная аудитория всё понимала.

---

## 📋 1. Телеметрия / Инфографика настроек (`ets2-gameplay-hud-ru.jpg`)

> Используется для обзора характеристик ПК, пресетов, графики или игровых настроек.

```text
Create a futuristic 16:9 dark cyber-slate (#0d1117) telemetry dashboard infographic in RUSSIAN language for [НАЗВАНИЕ ПРОЕКТА / ИГРЫ] with glowing cyan (#00F5FF) and magenta/amber accents. Show a central holographic wireframe of [ОБЪЕКТ В ЦЕНТРЕ, например: 6x4 semi-truck] surrounded by 6 sleek HUD cards with crisp Russian labels:
1. "[МЕТКА 1, например: МАКС. СКОРОСТЬ 180+ КМ/Ч]"
2. "[МЕТКА 2, например: ДВИГАТЕЛЬ 780 Л.С.]"
3. "[МЕТКА 3, например: ШАССИ 6x4 УСТОЙЧИВОСТЬ]"
4. "[МЕТКА 4, например: ТОРМОЗ 1.6 / СТАБИЛЬНОСТЬ 0.85]"
5. "[МЕТКА 5, например: ГРАФИКА 2K / 400% МАСШТАБ]"
6. "[МЕТКА 6, например: 38 РАДИОСТАНЦИЙ]"
Ultra-clean modern UI aesthetic, sharp readable Russian Cyrillic text, no garbled letters.
```

---

## ⌨️ 2. Схема клавиатуры / управления со стрелками (`ets2-keyboard-75-ru.jpg`)

> Подходит для любых гайдов по биндам (ETS2, CS2, GTA и т.д.).

```text
Create a clean, dark-themed 16:9 visual infographic diagram of a compact 75% keyboard layout in RUSSIAN language for [ИГРА] controls on a dark slate background (#0d1117) with glowing cyan (#00F5FF) and amber-orange (#F59E0B) keycaps. Clearly highlight with sharp Russian Cyrillic callout labels:
- W/A/S/D ("Газ / Тормоз / Руль")
- Q/E ("Ретардер -/+")
- R ("Двигатель")
- T ("Прицеп")
- U ("Ось шасси")
- C ("Круиз")
- Shift+R ("Радио")
- Space ("Ручник")
- Arrow keys ("Свободная камера")
- Home/End ("Окна")
Clean modern tech infographic style, sharp readable Russian Cyrillic text, no garbled letters.
```

---

## 📐 3. Чертёж-рентген со стрелками (Blueprint Callout) (`truck-*.jpg`)

> Идеально для разбора конкретных моделей, железа, наушников, девайсов или тюнинга. **Единый стандарт оформления:** одинаковые тёмные HUD-плашки с угловыми скобками и тонкими линиями-указателями.

```text
Create a sleek 16:9 dark cyber-slate (#0d1117) technical callout blueprint illustration with subtle grid lines and minimalist HUD corner framing. Show a [МОДЕЛЬ, например: Volvo FH Aero 2024 6x4 semi-truck] in consistent side-three-quarter view with partial cyan/amber X-ray drivetrain cutaway.

Strict layout & uniform callout style:
- Top-left HUD title block: "[НАЗВАНИЕ МОДЕЛИ]" and subtitle "SPECIFICATION // TECHNICAL BLUEPRINT"
- Every component label MUST be enclosed inside an identical dark semi-transparent (#111822, 85% opacity) rounded HUD pill badge with a crisp 1px glowing border and small corner brackets — NEVER floating plain text:
  - Cyan (#00F5FF) badge & thin arrow: "[Кабина: Aero / Globetrotter XL]"
  - Amber (#F59E0B) badge & thin arrow: "[Двигатель: D17 780 л.с.]"
  - Amber (#F59E0B) badge & thin arrow: "[КПП: 12-ст. Overdrive + Ретардер]"
  - Cyan (#00F5FF) badge & thin arrow: "[Шасси: 6x4 (макс. устойчивость)]"
  - Cyan (#00F5FF) badge & thin arrow: "[Шины: 315/70 (или 315/80)]"
- Connect each badge to the exact part with a thin straight/angled leader line ending in a small glowing dot.
Ultra-clean consistent tech diagram series style, crisp geometric sans-serif white text, sharp readable Russian Cyrillic text, no garbled letters.
```

---

## 🖼️ 4. Обложка и кинематографичный арт (`ets2-banner.jpg`, `ets2-tuning-garage.jpg`)

> Используется для шапки `README` без лишнего текста.

```text
Create a sleek, modern 16:9 widescreen hero banner for a GitHub repository about [ТЕМА]. Show [СЦЕНА, например: a futuristic aerodynamic European semi-truck speeding on a scenic highway at golden sunset / four custom trucks parked inside an illuminated high-tech garage at night] with glowing cyan (#00F5FF) and warm amber/magenta accents, glossy reflections, ultra-clean dark cyber-HUD aesthetic, zero text, no garbled letters.
```

---

## 💡 Памятка для передачи новому ИИ-агенту

Достаточно написать любому новому ИИ одну фразу:
> *«Оформляй в стиле репозиториев **Vektor010 / NexCore PC** по файлу `AI_STYLE_PROMPTS.md`: фон `#0d1117`, неон `#00F5FF` и `#FF00E5`, центрированный `README.md` + `README.ru.md` с бейджами `for-the-badge`, спойлерами `<details>` и 16:9 нейроИИ-картинками с русскими подписями».*
