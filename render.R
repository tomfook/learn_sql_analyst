#!/usr/bin/env Rscript

# SQL Lecture Slides Renderer
# このスクリプトはRmarkdownファイルをHTMLスライドにレンダリングします

# 必要なパッケージの確認とインストール
packages <- c("rmarkdown", "DBI", "RSQLite", "knitr")

for (pkg in packages) {
  if (!require(pkg, character.only = TRUE, quietly = TRUE)) {
    cat(sprintf("パッケージ '%s' をインストールしています...\n", pkg))
    install.packages(pkg, repos = "https://cran.rstudio.com/")
    library(pkg, character.only = TRUE)
  }
}

# Rmarkdownファイルのレンダリング
cat("スライドをレンダリングしています...\n")
rmarkdown::render(
  input = "sql_lecture_slides.Rmd",
  output_file = "sql_lecture_slides.html",
  quiet = FALSE
)

cat("\n✓ レンダリング完了！\n")
cat("生成されたファイル: sql_lecture_slides.html\n")
cat("\nブラウザで開くには:\n")
cat("  open sql_lecture_slides.html  (macOS)\n")
cat("  xdg-open sql_lecture_slides.html  (Linux)\n")
cat("  start sql_lecture_slides.html  (Windows)\n")
