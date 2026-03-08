Этот каталог готов для публикации в GitHub Pages.

Как опубликовать (быстрый способ, из корня репозитория):

1) Скопировать/закоммитить изменения в `docs/` в git и запушить в `main` (или вашу основную ветку):

   git add docs
   git commit -m "Add docs for GH Pages"
   git push

2) В настройках репозитория на GitHub (Settings → Pages) выбрать ветку `main` и папку `/docs` и сохранить — через минуту сайт будет доступен.

Автоматический деплой через git subtree:

Если вы хотите пушить в ветку `gh-pages`, выполните:

   git add docs && git commit -m "docs: update" || true
   git subtree push --prefix docs origin gh-pages

После этого GitHub Pages будет доступен по адресу: https://<your-username>.github.io/<repo-name>/

Примечания:
- Некоторые функции приложения (доступ к файловой системе, native dialogs) работают только внутри Electron и не будут работать на GitHub Pages.
- Если нужно, я могу помочь подготовить минимальную версию, чтобы все интерфейсы работали в браузере (убрать `require(...)` и заменить на веб-аналоги).
