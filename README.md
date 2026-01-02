# Pomo

シンプルなウィジェットアプリ。ホーム画面とロック画面に「00:00」を表示します。

## 必要環境

- macOS（Xcode実行用）
- Xcode 15以上
- iOS 16以上のiPhone/iPad
- Apple ID（無料でOK）

## ビルド手順

### 1. Xcodeでプロジェクトを開く

```bash
open Pomo/Pomo.xcodeproj
```

### 2. 署名の設定

1. 左のナビゲーターで「Pomo」プロジェクトを選択
2. 「Signing & Capabilities」タブを選択
3. 「Team」で自分のApple IDを選択
4. 「PomoWidgetExtension」ターゲットでも同様に設定

**初回のみ**: Apple IDをXcodeに追加する場合
- Xcode → Settings → Accounts → 「+」ボタン → Apple IDでログイン

### 3. Bundle Identifierの変更

デフォルトの `com.example.Pomo` を変更してください：

1. 「Pomo」ターゲット → 「General」タブ
2. Bundle Identifier を `com.あなたの名前.Pomo` に変更
3. 「PomoWidgetExtension」ターゲットも同様に `com.あなたの名前.Pomo.PomoWidget` に変更

## 実機へのインストール

### iPhone/iPadへの導入

1. デバイスをMacにUSB接続
2. Xcodeで上部のデバイス選択から接続したデバイスを選択
3. 「▶」ボタン（Run）をクリック

**初回のみ**: デバイスで開発者を信頼する
1. 設定 → 一般 → VPNとデバイス管理
2. デベロッパAPP → 自分のApple IDを選択
3. 「信頼」をタップ

## ウィジェットの追加方法

### ホーム画面ウィジェット

1. ホーム画面を長押し
2. 左上の「+」ボタンをタップ
3. 「Pomo」を検索して選択
4. サイズを選んで「ウィジェットを追加」

### ロック画面ウィジェット（iOS 16以上）

1. ロック画面を長押し
2. 「カスタマイズ」をタップ
3. ロック画面を選択
4. ウィジェット追加エリアをタップ
5. 「Pomo」を選択

## プロジェクト構成

```
Pomo/
├── Pomo.xcodeproj/     # Xcodeプロジェクト
├── Pomo/               # メインアプリ
│   ├── PomoApp.swift   # アプリエントリポイント
│   ├── ContentView.swift # 設定画面
│   └── Assets.xcassets/
└── PomoWidget/         # ウィジェット拡張
    ├── PomoWidget.swift
    ├── PomoWidgetBundle.swift
    └── Assets.xcassets/
```

## 注意事項

- 無料のApple IDでは7日ごとに再インストールが必要です
- Apple Developer Program（有料）に加入すると1年間有効になります
