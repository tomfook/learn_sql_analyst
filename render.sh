#!/bin/bash

# SQL Lecture Slides Renderer
# このスクリプトはRmarkdownファイルをHTMLスライドにレンダリングします

set -e

echo "==================================="
echo "SQL Lecture Slides Renderer"
echo "==================================="
echo ""

# Rがインストールされているか確認
if ! command -v Rscript &> /dev/null; then
    echo "エラー: Rがインストールされていません"
    echo ""
    echo "Rのインストール方法:"
    echo "  macOS: brew install r"
    echo "  Ubuntu/Debian: sudo apt-get install r-base"
    echo "  その他: https://www.r-project.org/"
    exit 1
fi

echo "Rのバージョン:"
R --version | head -n 1
echo ""

# render.Rスクリプトを実行
echo "スライドをレンダリングしています..."
Rscript render.R

# 実行権限がない場合のため
if [ $? -ne 0 ]; then
    echo "直接レンダリングを試みます..."
    Rscript -e "rmarkdown::render('sql_lecture_slides.Rmd')"
fi

echo ""
echo "==================================="
echo "レンダリング完了！"
echo "==================================="
