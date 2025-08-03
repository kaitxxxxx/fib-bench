#!/usr/bin/env bash

set -e

N=44

echo "フィボナッチベンチマーク (n=$N) を開始..."

# Rustのコンパイル
echo "Rustコードをコンパイル中..."
rustc -O rust/fib.rs -o rust/fib
go build -o go/fib go/fib.go

# ベンチマーク実行
echo "ベンチマーク実行中..."
hyperfine -r 10 \
  --export-csv result.csv \
  "./rust/fib $N" \
  "./go/fib $N" \
  "node node/fib.js $N" \
  "php php/fib.php $N"

echo "ベンチマーク完了! 結果は result.csv に保存されました。"

# クリーンアップ
rm -f rust/fib 