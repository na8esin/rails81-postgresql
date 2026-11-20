- docker
- rails8系最新
- postgresql

## 初回セットアップ

```bash
docker compose build
docker compose run --rm rails rails new . -d postgresql
# rails newしてできた .git は削除
rm -rf src/.git src/.keep
```

`src/config/database.yml` の `default:` に以下を追加

```yaml
  host: <%= ENV.fetch("DB_HOST", "localhost") %>
  username: <%= ENV.fetch("DB_USERNAME", "postgres") %>
  password: <%= ENV["DB_PASSWORD"] %>
```

```bash
docker compose run --rm rails bin/rails db:create
```

## 起動

```bash
docker compose up
# → http://localhost:3000
```

※ `docker compose run` だと compose.yml の ports は無視されるので、run で起動するときは `-p 3000:3000` を付ける

```bash
docker compose run -p 3000:3000 --rm rails bash
bin/rails s -b 0.0.0.0
```
