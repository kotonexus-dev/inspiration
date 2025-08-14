#!/bin/bash

# 📁 ファイルの場所を指定（このフォルダに quotes.txt / words.txt を置いてください）
SCRIPT_DIR="/Users/sylvieyang/msEngineerBC2504/section1-5/advanced"
QUOTES_FILE="$SCRIPT_DIR/quotes.txt"
WORDS_FILE="$SCRIPT_DIR/words.txt"

# 📅 カウントの基準日（何日目かを計算するため）
START_DATE="2025-01-01"

# 📆 macOS用日数差の計算
start_sec=$(date -j -f "%Y-%m-%d" "$START_DATE" "+%s")
today_sec=$(date "+%s")
day_number=$(( (today_sec - start_sec) / 86400 ))

# 📊 各ファイルの行数を取得
quote_lines=$(wc -l < "$QUOTES_FILE")
word_lines=$(wc -l < "$WORDS_FILE")

# 📍 今日表示する行番号を計算（quotes は3行1セット）
quote_line=$((day_number % (quote_lines / 3) + 1))
word_line=$((day_number % word_lines + 1))

# 🐮 曜日に応じて cowsay のキャラクターを変更
animals=(dragon default elephant ghostbusters hellokitty moose stegosaurus)
animal=${animals[$((day_number % 7))]}

# 🎈 あいさつメッセージ（ポップ風）
datetime=$(date "+%a, %b %d – %H:%M")
echo -e "\n🎈 Hello! Today is $datetime 🕘 Let’s make it a good one!" | lolcat

# 💬 名言を表示（3行1セット）
echo -e "\n💬 Quote of the Day:" | lolcat
start=$(( (quote_line) * 3 + 1))
end=$(( start + 2 ))
sed -n "${start},${end}p" "$QUOTES_FILE" | lolcat

# 📚 英単語を表示（1行）
echo -e "\n📚 Word of the Day:" | lolcat
sed -n "${word_line}p" "$WORDS_FILE" | lolcat

# 🔮 fortune + cowsay + カラフル表示
echo -e "\n🔮 Fortune of the Day:" | lolcat
fortune -s | cowsay -f "$animal" | lolcat

