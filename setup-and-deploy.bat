@echo off
chcp 65001 >nul
cls
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo 🚀 キャリアアップ助成金管理アプリ
echo    自動セットアップ＆デプロイスクリプト
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

REM Node.jsのチェック
echo 🔍 環境チェック中...
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo ❌ Node.jsがインストールされていません
    echo    https://nodejs.org/ からインストールしてください
    pause
    exit /b 1
)

echo ✅ Node.js インストール済み
echo.

REM ファイル配置チェック
echo 🔍 ファイル配置チェック中...
set ERRORS=0

if not exist "app" (
    echo ❌ app\ フォルダが見つかりません
    set /a ERRORS=%ERRORS%+1
) else (
    echo ✅ app\ フォルダ
)

if not exist "app\layout.js" (
    echo ❌ app\layout.js が見つかりません
    set /a ERRORS=%ERRORS%+1
) else (
    echo ✅ app\layout.js
)

if not exist "app\page.js" (
    echo ❌ app\page.js が見つかりません
    set /a ERRORS=%ERRORS%+1
) else (
    echo ✅ app\page.js
)

if not exist "package.json" (
    echo ❌ package.json が見つかりません
    set /a ERRORS=%ERRORS%+1
) else (
    echo ✅ package.json
)

if not exist "next.config.js" (
    echo ❌ next.config.js が見つかりません
    set /a ERRORS=%ERRORS%+1
) else (
    echo ✅ next.config.js
)

echo.

if %ERRORS% gtr 0 (
    echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    echo ❌ ファイル配置エラー
    echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
    echo.
    echo 正しい構成：
    echo.
    echo subsidy-app\
    echo ├── app\
    echo │   ├── layout.js
    echo │   └── page.js
    echo ├── package.json
    echo ├── next.config.js
    echo └── setup-and-deploy.bat (このファイル^)
    echo.
    echo START_HERE.md を読んで、ファイルを正しく配置してください
    echo.
    pause
    exit /b 1
)

REM 依存関係のインストール
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo 📦 依存パッケージをインストール中...
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

call npm install

if %errorlevel% neq 0 (
    echo.
    echo ❌ npm install に失敗しました
    pause
    exit /b 1
)

echo.
echo ✅ インストール完了
echo.

REM ビルドテスト
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo 🔨 ビルドテスト中...
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

call npm run build

if %errorlevel% neq 0 (
    echo.
    echo ❌ ビルドに失敗しました
    echo.
    echo エラーメッセージを確認してください
    pause
    exit /b 1
)

echo.
echo ✅ ビルド成功
echo.

REM Vercel CLIのチェック
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo 🔍 Vercel CLIをチェック中...
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

where vercel >nul 2>nul
if %errorlevel% neq 0 (
    echo 📦 Vercel CLIをインストール中...
    call npm install -g vercel
    
    if %errorlevel% neq 0 (
        echo.
        echo ❌ Vercel CLIのインストールに失敗しました
        echo.
        echo 手動でインストールしてください：
        echo   npm install -g vercel
        pause
        exit /b 1
    )
)

echo ✅ Vercel CLI インストール済み
echo.

REM デプロイ
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo 🚀 Vercelにデプロイ中...
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo 質問が表示されたら、以下のように答えてください：
echo   Set up and deploy? → Y
echo   Link to existing project? → N
echo   Project name? → subsidy-app (または好きな名前^)
echo   Directory? → ./ (そのままEnter^)
echo   Modify settings? → N
echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.

call vercel

if %errorlevel% neq 0 (
    echo.
    echo ❌ デプロイに失敗しました
    pause
    exit /b 1
)

echo.
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo ✅ デプロイ成功！
echo ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
echo.
echo 🎊 本番環境にデプロイするには：
echo    vercel --prod
echo.
echo 📝 ファイルを編集した後の再デプロイ：
echo    vercel --prod
echo.

pause
