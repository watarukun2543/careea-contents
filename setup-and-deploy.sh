#!/bin/bash

clear
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 キャリアアップ助成金管理アプリ"
echo "   自動セットアップ＆デプロイスクリプト"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Node.jsのチェック
echo "🔍 環境チェック中..."
if ! command -v node &> /dev/null; then
    echo "❌ Node.jsがインストールされていません"
    echo "   https://nodejs.org/ からインストールしてください"
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
if [ "$NODE_VERSION" -lt 18 ]; then
    echo "❌ Node.js 18以上が必要です（現在: v$NODE_VERSION）"
    echo "   https://nodejs.org/ から最新版をインストールしてください"
    exit 1
fi

echo "✅ Node.js $(node -v)"
echo ""

# ファイル配置チェック
echo "🔍 ファイル配置チェック中..."
ERRORS=0

if [ ! -d "app" ]; then
    echo "❌ app/ フォルダが見つかりません"
    ERRORS=$((ERRORS + 1))
else
    echo "✅ app/ フォルダ"
fi

if [ ! -f "app/layout.js" ]; then
    echo "❌ app/layout.js が見つかりません"
    ERRORS=$((ERRORS + 1))
else
    echo "✅ app/layout.js"
fi

if [ ! -f "app/page.js" ]; then
    echo "❌ app/page.js が見つかりません"
    ERRORS=$((ERRORS + 1))
else
    echo "✅ app/page.js"
fi

if [ ! -f "package.json" ]; then
    echo "❌ package.json が見つかりません"
    ERRORS=$((ERRORS + 1))
else
    echo "✅ package.json"
fi

if [ ! -f "next.config.js" ]; then
    echo "❌ next.config.js が見つかりません"
    ERRORS=$((ERRORS + 1))
else
    echo "✅ next.config.js"
fi

echo ""

if [ $ERRORS -gt 0 ]; then
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo "❌ ファイル配置エラー"
    echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    echo ""
    echo "正しい構成："
    echo ""
    echo "subsidy-app/"
    echo "├── app/"
    echo "│   ├── layout.js"
    echo "│   └── page.js"
    echo "├── package.json"
    echo "├── next.config.js"
    echo "└── setup-and-deploy.sh (このファイル)"
    echo ""
    echo "START_HERE.md を読んで、ファイルを正しく配置してください"
    echo ""
    exit 1
fi

# 依存関係のインストール
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📦 依存パッケージをインストール中..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

npm install

if [ $? -ne 0 ]; then
    echo ""
    echo "❌ npm install に失敗しました"
    exit 1
fi

echo ""
echo "✅ インストール完了"
echo ""

# ビルドテスト
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔨 ビルドテスト中..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

npm run build

if [ $? -ne 0 ]; then
    echo ""
    echo "❌ ビルドに失敗しました"
    echo ""
    echo "エラーメッセージを確認してください"
    exit 1
fi

echo ""
echo "✅ ビルド成功"
echo ""

# Vercel CLIのチェック
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🔍 Vercel CLIをチェック中..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

if ! command -v vercel &> /dev/null; then
    echo "📦 Vercel CLIをインストール中..."
    npm install -g vercel
    
    if [ $? -ne 0 ]; then
        echo ""
        echo "❌ Vercel CLIのインストールに失敗しました"
        echo ""
        echo "手動でインストールしてください："
        echo "  npm install -g vercel"
        exit 1
    fi
fi

echo "✅ Vercel CLI $(vercel --version)"
echo ""

# デプロイ
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 Vercelにデプロイ中..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "質問が表示されたら、以下のように答えてください："
echo "  Set up and deploy? → Y"
echo "  Link to existing project? → N"
echo "  Project name? → subsidy-app (または好きな名前)"
echo "  Directory? → ./ (そのままEnter)"
echo "  Modify settings? → N"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

vercel

if [ $? -ne 0 ]; then
    echo ""
    echo "❌ デプロイに失敗しました"
    exit 1
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ デプロイ成功！"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "🎊 本番環境にデプロイするには："
echo "   vercel --prod"
echo ""
echo "📝 ファイルを編集した後の再デプロイ："
echo "   vercel --prod"
echo ""
