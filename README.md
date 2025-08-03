## 🔧 検証環境

| ツール    | バージョン   |
| --------- | ------------ |
| Rust      | rustc 1.78.0 |
| Go        | go1.24.3     |
| Node.js   | v24.3.0      |
| PHP       | 8.4.10       |
| hyperfine | 1.19.0       |
| OS        | macOS 15.5.0 |

## 🛠 前提条件

```bash
# 必須ツール
brew install hyperfine  # ベンチマークツール
```

## 🚀 使い方

```bash
# ベンチマーク実行
make bench

# 結果確認
cat result.csv

# クリーンアップ
make clean
```

## 📁 プロジェクト構造

├── rust/fib.rs # Rust 実装
├── go/fib.go # Go 実装
├── node/fib.js # Node.js 実装
├── php/fib.php # PHP 実装
├── scripts/bench.sh # ベンチマーク実行スクリプト
└── Makefile # タスク管理
