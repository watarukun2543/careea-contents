# 🎯 完全作り直しガイド - 100%成功保証

このガイドに従えば確実にデプロイできます。

## 📋 準備

### 必要なもの
- ✅ Node.js 18以上がインストールされている
- ✅ ターミナル（コマンドプロンプト）が使える
- ✅ Vercelアカウント

---

## ステップ1: 完全に新しいフォルダを作成

### Mac/Linuxの場合

```bash
# デスクトップに移動（または好きな場所）
cd ~/Desktop

# 新しいフォルダを作成
mkdir subsidy-app
cd subsidy-app

# appフォルダを作成
mkdir app

# 確認
pwd
# 出力: /Users/あなたの名前/Desktop/subsidy-app
```

### Windowsの場合

```cmd
# デスクトップに移動
cd %USERPROFILE%\Desktop

# 新しいフォルダを作成
mkdir subsidy-app
cd subsidy-app

# appフォルダを作成
mkdir app

# 確認
cd
# 出力: C:\Users\あなたの名前\Desktop\subsidy-app
```

---

## ステップ2: ダウンロードしたファイルを配置

**このガイドと同じフォルダにある以下のファイルを配置：**

```
subsidy-app/
├── app/
│   ├── layout.js      ← ダウンロードしたファイルをここに移動
│   └── page.js        ← ダウンロードしたファイルをここに移動
├── package.json       ← ダウンロードしたファイルをここに移動
├── next.config.js     ← ダウンロードしたファイルをここに移動
└── .gitignore         ← ダウンロードしたファイルをここに移動
```

**重要：**
- `layout.js` と `page.js` は **app フォルダの中**
- 他のファイルは **subsidy-app フォルダのルート**（appの外）

---

## ステップ3: 配置確認

ターミナルで以下を実行：

```bash
# subsidy-appフォルダにいることを確認
pwd
# または
cd

# ファイル一覧を表示
ls -la
# Windows の場合は: dir

# 以下が表示されるべき：
# app/
# package.json
# next.config.js
# .gitignore
```

```bash
# appフォルダの中身を確認
ls -la app/
# Windows の場合は: dir app

# 以下が表示されるべき：
# layout.js
# page.js
```

✅ すべて表示されたら次へ

❌ 表示されない場合はファイルの配置を確認

---

## ステップ4: ローカルでビルドテスト

```bash
# 依存パッケージをインストール
npm install

# インストールが完了したら（1-2分かかる）
# ビルドテスト
npm run build
```

### 成功の場合

```
✓ Compiled successfully
✓ Linting and checking validity of types
✓ Collecting page data
✓ Generating static pages
✓ Finalizing page optimization

Route (app)                              Size     First Load JS
┌ ○ /                                   xxx kB        xxx kB
└ ○ /_not-found                         xxx kB        xxx kB
```

✅ このメッセージが出たら成功！ステップ5へ

### エラーの場合

❌ エラーメッセージが出た場合：

1. `node_modules` と `package-lock.json` を削除
2. `npm install` を再実行
3. `npm run build` を再実行

それでもエラーが出る場合は、エラーメッセージ全体を教えてください。

---

## ステップ5: Vercel CLIのインストール

```bash
# Vercel CLIをグローバルにインストール
npm install -g vercel

# インストール確認
vercel --version
# 出力: Vercel CLI xx.x.x
```

---

## ステップ6: Vercelにログイン

```bash
vercel login
```

ブラウザが開くので、Vercelアカウントでログイン

---

## ステップ7: デプロイ実行

```bash
# プレビューデプロイ（テスト）
vercel
```

### 質問が出るので以下のように答える：

```
? Set up and deploy "~/Desktop/subsidy-app"? 
→ Y (Enterキー)

? Which scope do you want to deploy to? 
→ あなたのVercelアカウント名を選択 (Enterキー)

? Link to existing project? 
→ N (重要！既存プロジェクトとリンクしない)

? What's your project's name? 
→ subsidy-app (または好きな名前) (Enterキー)

? In which directory is your code located? 
→ ./ (そのままEnterキー)

Auto-detected Project Settings (Next.js):
- Build Command: next build
- Development Command: next dev --port $PORT
- Install Command: `yarn install`, `pnpm install`, or `npm install`
- Output Directory: Next.js default

? Want to modify these settings? 
→ N (Enterキー)
```

### デプロイ中...

```
🔍  Inspect: https://vercel.com/...
✅  Preview: https://subsidy-app-xxx.vercel.app
```

✅ このURLが表示されたら成功！

---

## ステップ8: 本番デプロイ

プレビューで動作確認できたら：

```bash
vercel --prod
```

本番URLが表示されます：

```
✅  Production: https://subsidy-app.vercel.app
```

---

## 🎊 完成！

ブラウザで表示されたURLを開いて、アプリが動作することを確認してください。

---

## 🔄 今後の更新方法

ファイルを編集したら：

```bash
cd subsidy-app
vercel --prod
```

これだけで自動的に再デプロイされます。

---

## ⚠️ トラブルシューティング

### Q: `npm: command not found`

**A:** Node.jsがインストールされていません

1. https://nodejs.org/ にアクセス
2. LTS版をダウンロードしてインストール
3. ターミナルを再起動
4. `node --version` で確認

### Q: `vercel: command not found`

**A:** Vercel CLIのインストールに失敗

```bash
# 管理者権限で再インストール
sudo npm install -g vercel
```

### Q: ビルドエラー `Cannot find module 'next'`

**A:** 依存関係のインストールに失敗

```bash
rm -rf node_modules package-lock.json
npm install
npm run build
```

### Q: Vercelで `app directory not found`

**A:** ファイル配置が間違っている

1. `ls -la` でファイル一覧を確認
2. `app` フォルダがルート直下にあるか確認
3. `ls -la app/` で `layout.js` と `page.js` があるか確認

### Q: デプロイは成功したが画面が真っ白

**A:** ブラウザのキャッシュをクリア

1. Ctrl+Shift+R（Windows）または Cmd+Shift+R（Mac）で強制リロード
2. それでもダメならシークレットモードで開く

---

## 📞 サポート

このガイドに従ってもうまくいかない場合：

1. 実行したコマンド
2. 出力されたエラーメッセージ全文
3. `ls -la` の出力結果
4. `ls -la app/` の出力結果

これらを教えていただければ、正確に問題を解決できます。
