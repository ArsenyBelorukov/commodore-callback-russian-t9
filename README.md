# Russian T9 для Commodore Callback 8020

Russian T9 dictionary for the Commodore Callback 8020 running Sailfish OS. Adds Russian multi-tap and predictive text input on the physical keypad.

После установки пакета на физических кнопках доступны два режима русского ввода. В побуквенном режиме нажимай одну кнопку несколько раз, чтобы выбрать букву. В режиме T9 нажимай кнопку один раз на каждую букву, и телефон предложит слова.

На Sailfish OS 5.3.0.27 штатный пакет `tt9-layouts` уже содержит `/usr/share/keypad/ru-RU.layout`. Пакет из этого репозитория добавляет словарь `/usr/share/keypad/ru-RU.sqlite`. Экранная клавиатура «ЙЦУКЕН» устанавливается отдельно.

## Установка

1. Открой [Releases в исходном репозитории](https://github.com/ArsenyBelorukov/commodore-callback-russian-t9/releases). Скачай файл `tt9-dictionary-ru-ru-<версия>-1.noarch.rpm` из раздела **Assets** нужного релиза и перенеси его в `Downloads` на телефоне.
2. Включи **Developer mode**, открой **Terminal** на телефоне и выполни команды. В первой строке укажи версию скачанного RPM.

   ```sh
   VERSION=1.0.0
   pkcon install-local "$HOME/Downloads/tt9-dictionary-ru-ru-${VERSION}-1.noarch.rpm"
   ```

   При запросе авторизации введи код разблокировки телефона.

3. Перезагрузи телефон, выбери русский язык ввода и проверь оба режима в **Notes**. Клавиша `#` переключает режим набора.

Удаление пакета и его словаря.

```sh
pkcon remove tt9-dictionary-ru-ru
```

## Русская раскладка физических кнопок

```text
# Generated from Traditional T9. digit=characters.

0= \n@_#%[]{}§|^<>\\/=*+
1=,.-«»()&`~;:'"!?
2=абвг
3=деёжз
4=ийкл
5=мноп
6=рсту
7=фхцч
8=шщъы
9=ьэюя
```

## Как внести изменения

1. Сделайте форк репозитория и создайте ветку от актуальной `main`. Если у вас есть права на запись, можно создать ветку в исходном репозитории.
2. Внесите изменения. Если они затрагивают словарь или упаковку, соберите RPM локально по инструкции ниже. Если проверили ввод на телефоне, укажите версию Sailfish OS и результат проверки.
3. Откройте pull request в `main` исходного репозитория. Опишите изменение и укажите, как его проверили.

## Как выпустить релиз

1. Проверьте pull request и влейте изменения в `main`. Push и pull request не запускают сборку RPM.
2. На странице **Releases → Draft a new release** создайте тег для проверенного коммита из `main`. Используйте формат `vMAJOR.MINOR.PATCH`. Например, после `v1.0.0` для исправления подойдёт `v1.0.1`.
3. Опишите изменения и нажмите **Publish release**. GitHub Actions проверит тег и соберёт RPM. Для тега `v1.0.1` файл будет называться `tt9-dictionary-ru-ru-1.0.1-1.noarch.rpm`.
4. Проверьте статус **Build RPM** в **Actions** и наличие файла в **Assets** релиза. Если сборка упала из-за временной ошибки, перезапустите её на том же коммите. Если для исправления нужен коммит, выпустите следующий тег.

## Локальная сборка

Для локальной сборки на Linux понадобятся Git, Python 3 с модулем SQLite и `rpmbuild`. В Ubuntu инструменты RPM устанавливаются командой `sudo apt-get install rpm`.

```sh
./build-rpm.sh 1.0.0
```

Готовый пакет появится в `build/rpmbuild/RPMS/noarch/`. Он не зависит от архитектуры раннера. Скрипт скачивает закреплённые версии Sailfish TT9 и Traditional T9 по HTTPS. Для сборки из уже скачанного дерева передай его абсолютный путь в `SAILFISH_TT9_SOURCE`.

## Как пересобрать ru-RU.sqlite

На macOS или Linux понадобятся Git и Python 3 с модулем SQLite. Из корня репозитория запусти:

```sh
./build-rpm.sh --sqlite-only
```

Файл появится в `build/keypad/ru-RU.sqlite`. Для этого режима `rpmbuild` и Docker не нужны. Сборщик Sailfish также генерирует словари `en`, `de-DE` и `fi-FI`, поскольку требует их в списке сборки. В русский RPM входит только база `ru-RU.sqlite`.

Если установлена утилита `sqlite3`, проверь базу командой ниже. Ожидаемый результат — `ok`.

```sh
sqlite3 -readonly build/keypad/ru-RU.sqlite 'PRAGMA integrity_check;'
```

## Источники словаря

База генерируется сборщиком [Sailfish TT9](https://github.com/sailfishos/tt9) из русского словаря [Traditional T9](https://github.com/sspanak/tt9). Уведомления об источниках и тексты лицензий GPL-3.0 и MIT включены в RPM.

## Лицензия

Проект распространяется по лицензии [GPL-3.0](LICENSE), потому что словарь собран из списка слов под GPL-3.0. Остальные источники словаря используют лицензии MIT и CC BY 4.0. Подробности в [THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt).
