# Орбита · выпуск веб-приложения

Статический сайт на Nginx. Автор проекта — Сергеев Антон Валентинович.

[Инфраструктура и отчёт](https://github.com/Anton-Sergeev-EA/yc-diploma-terraform) · [Ansible](https://github.com/Anton-Sergeev-EA/yc-diploma-ansible) · [GitHub Actions](https://github.com/Anton-Sergeev-EA/yc-diploma-app/actions) · [Yandex Container Registry](https://console.yandex.cloud/folders/b1gk9g4loea2uml6dg3i/container-registry/registries/crp6t0k0o7rp5snh875e)

## Локальная проверка

Нужны Docker Engine с Compose v2, Bash и curl.

```bash
docker build -t diploma-web:local .
docker compose up -d --wait
bash smoke.sh
docker compose down
```

Откройте http://127.0.0.1:8080. Локальный идентификатор сборки — `local`. Nginx работает от UID 101 без дополнительных capabilities, с доступной только для чтения корневой ФС и временным каталогом в памяти.

## Выпуск

GitHub Actions при push в любую ветку собирает и проверяет образ. Создание тега релиза не запускает сборку. После тестов образ получает тег полного SHA коммита. Только актуальная вершина main продвигается в `live`. ВМ загружает релиз из закрытого реестра. Задание завершается после совпадения SHA на публичном адресе с SHA коммита и проверки HTTP. При самостоятельном развёртывании задайте секрет `YC_PUSH_KEY` и переменные `REGISTRY_ID`, `DEPLOY_IP` по инструкции в репозитории инфраструктуры.

Образ — `cr.yandex/crp6t0k0o7rp5snh875e/orbita:live`. Чтение требует роли `container-registry.images.puller`. Для воспроизведения конкретной версии используйте digest из отчёта.

| Запрос | Ожидаемый результат |
|---|---|
| `GET /` | Страница с именем автора и ссылкой на коммит |
| `GET /version` | Полный SHA исходного кода |
| `GET /healthz` | HTTP 200, тело `ok` |
| `GET /missing` | HTTP 404 |
