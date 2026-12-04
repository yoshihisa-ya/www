# www
[Zensical](https://zensical.org/) でビルドしています（設定は `mkdocs.yml`）。

```sh
pip install -r requirements.txt
zensical serve   # ローカルでプレビュー
zensical build   # site/ に出力
```

`main` に push すると GitHub Actions がビルドし、`gh-pages` ブランチにデプロイします。
