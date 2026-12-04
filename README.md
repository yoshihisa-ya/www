# www
[Zensical](https://zensical.org/) でビルドしています（設定は `mkdocs.yml`）。

```sh
make serve   # venv を作成してローカルでプレビュー (http://localhost:8000)
make check   # CI と同じ strict ビルド
make build   # site/ に出力
make help    # その他のターゲット
```

`requirements.txt` を更新すると、次の `make` で venv の依存も入れ直されます。

`main` に push すると GitHub Actions がビルドし、`gh-pages` ブランチにデプロイします。
