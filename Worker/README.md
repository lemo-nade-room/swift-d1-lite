# ローカルの Worker と D1

リポジトリのルートから次のコマンドで起動できます。pnpm 12.5.1 が Node.js 26.13.1 を用意し、Cloudflare CLI の `cf dev` で開発サーバーを起動します。

```sh
cd Worker
pnpm install --frozen-lockfile
pnpm dev
```

`GET /` は D1 バインディング `env.DB` で SQL を実行し、成功すると `{"status":"ok"}` を返します。

```sh
curl http://127.0.0.1:8787/
```

ローカル D1 のデータは `.cloudflare/state/` に保存されます。
ブラウザでテーブルを閲覧したり SQL を実行したりするには、起動中に [Local Explorer](http://127.0.0.1:8787/cdn-cgi/local/explorer) を開きます。
ターミナルから同じデータベースを操作するには、`Worker/` で次のコマンドを実行します。

```sh
pnpm exec cf d1 raw 00000000-0000-4000-8000-000000000001 --local --sql "SELECT 'ok' AS status"
```

## 開発

`pnpm check` で TypeScript 7 の型検査、型情報を使う Oxlint、Oxfmt の書式検査を実行します。`pnpm format` で書式を修正できます。

`pnpm types` は `cf workers types` で `cloudflare.config.ts` からランタイムとバインディングの型を生成します。
`pnpm typecheck` では生成した型宣言も検査します。`pnpm build` でデプロイ用の Worker をローカルにビルドできます。
