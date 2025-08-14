# 🌟 inspiration.sh

毎回ターミナルを開くと、日替わりで元気が出るメッセージを表示してくれるシェルスクリプトです 🐮✨  
仕事や勉強を始める前のちょっとしたインスピレーションにどうぞ！
---
## ✅ 表示される内容

- 🎈 あいさつメッセージ（日時付き）
- 💬 名言（英語・繁体字・日本語の3か国語）
- 📚 英単語
- 🔮 Fortune（`cowsay` + 日替わり動物）
---
## 🔁 すべて日替わり表示！

- 名言・単語・cowsay のキャラは「日数に応じて順番に表示」され、全て表示し終わると最初に戻ります。
- 毎日違う言葉・動物・単語に出会えます。
---
## 📦 セットアップ方法

1. `inspiration.sh`, `quotes.txt`, `words.txt` を任意のフォルダに配置（例：`~/my-scripts/inspiration/`）

2. `.bashrc` または `.bash_profile` に以下を追加：

```bash
bash ~/my-scripts/inspiration/inspiration.sh
```
## 例：
```bash
🎈 Hello! Today is 日,  4 20 – 22:37 🕘 Let’s make it a good one!

💬 Quote of the Day:
🧘 Mindfulness is a way of befriending ourselves and our experience. - Jon Kabat-Zinn
🧘 正念是一種與自己及自身經驗為友的方式。— 喬恩·卡巴金
🧘 マインドフルネスとは、自分自身や自分の経験と友達になる方法である。— ジョン・カバットジン


📚 Word of the Day:
efficacy        効き目

🔮 Fortune of the Day:
 ____________________________________
/ "Say yur prayers, yuh flea-pickin' \
\ varmint!" -- Yosemite Sam          /
 ------------------------------------
  \
   \
      /\_)o<
     |      \
     | O . O|
      \_____/

```
