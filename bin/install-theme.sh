#!/usr/bin/env bash

set -ex

# -o 実行結果をファイルへ出力
# -s 進捗状況を非表示にする / -S ただしエラーは表示する
# -f HTTP エラーのときは失敗にする
# -L 転送先まで追う（外すと、版番号付き URL への転送で空のファイルになり unzip が失敗する）
curl -fsSL https://downloads.wordpress.org/theme/lightning.zip -o theme.zip
# -d 指定したディレクトリに展開
mkdir ./temp/
unzip theme.zip -d ./temp/themes
# 展開したのでもとのzipファイルを削除 -f はエラーメッセージを表示しない
rm -f theme.zip