# Установка CachyOS + Hyprland + Noctalia (с нуля, без DE)

Пошаговая инструкция по установке чистой CachyOS без рабочего стола и настройке минимального окружения под [hyprland.lua](./hyprland.lua).

---

## 1. Установка CachyOS (без DE)

1. Загрузись с флешки CachyOS и запусти установщик.
2. На шаге выбора окружения (**Desktop Environment**) выбери **No Desktop**.
3. В списке дополнительных пакетов ничего лишнего не отмечай — CachyOS сам поставит базовую систему, ядро, `NetworkManager` и `paru`.
4. Перезагрузись — после старта ты попадёшь в чистый TTY (консоль).

---

## 2. Сеть и обновление системы в TTY

Залогинься под своим пользователем. Если нужен Wi-Fi:

```bash
nmtui
```

Обнови систему:

```bash
sudo pacman -Syu
```

---

## 3. База Wayland и Hyprland

Установи композитор, XDG-порталы (для шаринга экрана, диалогов файлов и работы GTK/Qt-приложений), агент прав доступа и буфер обмена:

```bash
sudo pacman -S hyprland xdg-desktop-portal-hyprland xdg-desktop-portal-gtk qt5-wayland qt6-wayland hyprpolkitagent wl-clipboard
```

> Если звук не установлен в базе, добавь `pipewire wireplumber pipewire-pulse`.

---

## 4. Установка Noctalia

Пакет **Noctalia** доступен напрямую в официальном репозитории `[extra]`:

```bash
sudo pacman -S noctalia
```

Опционально (рекомендация из документации Noctalia для снижения фрагментации памяти при долгих сессиях):

```bash
sudo pacman -S jemalloc
```

---

## 5. Установка программ из конфига

Вместо `nautilus` ставим лёгкий `thunar` (в `hyprland.lua` бинд `Super + E` уже обновлён на него):

```bash
sudo pacman -S kitty thunar hyprshot lact
paru -S zen-browser-bin capitaine-cursors
```

*(Для архивов и миниатюр в Thunar при желании можно доустановить `thunar-archive-plugin file-roller tumbler`.)*

---

## 6. Логин-менеджер (вместо SDDM)

### Вариант А — без DM (самый минималистичный)

Логинишься в TTY и запускаешь:

```bash
start-hyprland
```

Чтобы запускался автоматически после входа в TTY1, добавь в `~/.zprofile` (или `~/.bash_profile`, если используешь bash):

```bash
if [ -z "$DISPLAY" ] && [ "$XDG_VTNR" -eq 1 ]; then
    exec start-hyprland
fi
```

### Вариант Б — `greetd` + `tuigreet`

```bash
sudo pacman -S greetd greetd-tuigreet
```

Отредактируй `/etc/greetd/config.toml` (секция `[default_session]`):

```toml
[default_session]
command = "tuigreet --time --remember --cmd start-hyprland"
user = "greeter"
```

Включи сервис:

```bash
sudo systemctl enable greetd
```

---

## 7. Конфиг Hyprland и запуск

Создай папку и скопируй туда свой `hyprland.lua`:

```bash
mkdir -p ~/.config/hypr
cp /путь/к/hyprland.lua ~/.config/hypr/hyprland.lua
```

Перезагрузись (`reboot`) или запусти сразу из TTY:

```bash
start-hyprland
```

> **Примечание для NVIDIA:** если используется видеокарта NVIDIA, перед первым запуском проверь [вики Hyprland про NVIDIA](https://wiki.hypr.land/0.57.0/configuring/extra/nvidia/) (обычно нужен параметр ядра `nvidia_drm.modeset=1` и пара `hl.env` переменных). Для AMD и Intel всё работает из коробки.
