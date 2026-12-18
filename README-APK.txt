WOOZEX ENDURO — СБОРКА APK ЧЕРЕЗ GITHUB (бесплатно, примерно 5-10 минут)

В этой папке исходники игры и готовый workflow для сборки APK:
  .github/workflows/android-apk.yml
(копия этого же файла лежит в корне: android-apk-workflow-COPY.yml)

ШАГИ
1. Создайте на github.com новый репозиторий (Private или Public, без README).
2. Загрузите содержимое папки В КОРЕНЬ репозитория:
   Add file -> Upload files -> перетащите файлы и папки (src, assets, scripts, index.html, package.json и т.д.).
3. ВАЖНО: папка .github начинается с точки, и многие телефоны / загрузчики её пропускают.
   Проверьте, что в репозитории есть файл .github/workflows/android-apk.yml.
   Если нет: Add file -> Create new file -> в поле имени введите
       .github/workflows/android-apk.yml
   (косые черты сами создадут папки), вставьте туда содержимое android-apk-workflow-COPY.yml и нажмите Commit.
4. Откройте вкладку Actions -> слева "Build Woozex Enduro APK" -> Run workflow.
   (Сборка также стартует сама при каждом коммите в main/master.)
5. Когда появится зелёная галочка, откройте этот запуск, внизу в разделе Artifacts
   скачайте "Woozex-Enduro-APK". Внутри ZIP лежит app-debug.apk.
6. Установите app-debug.apk на телефон (разрешите установку из неизвестных источников).
   Если стоит старая версия игры — сначала удалите её.

Если сборка упала красным: откройте упавший шаг и пришлите мне текст ошибки — поправлю.
