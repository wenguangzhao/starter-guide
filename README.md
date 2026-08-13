# AI活用スターターキット

非エンジニアのメンバーが AI（Claude）と上手に仕事を進めるためのキットです。
考え方はひとつだけ：**「AIは自販機ではなく、外注先」**。

## 中身

| ファイル | 何か |
|---|---|
| `guide/ai-starter-guide.md` | 1ページの活用ガイド（読む用・配布用） |
| `skills/uchiawase-first/` | スキル本体。導入すると、AI が着手前に要件を確認してくれるようになる |
| `dist/uchiawase-first.zip` | claude.ai にアップロードする用のパッケージ |

ガイドは「人」に框組みを教え、スキルは「AI」に同じ框組みで振る舞わせます。
どちらか片方でも効果はありますが、セットで使うと毎回の対話がガイドの復習になります。

## スキルの導入方法

### claude.ai（Web / デスクトップアプリ）の場合

1. [`dist/uchiawase-first.zip`](dist/uchiawase-first.zip) をダウンロードする
2. claude.ai の **設定（Settings）→ 機能（Capabilities）→ スキル** を開く
3. zip をアップロードして有効化する

※ 組織の管理者であれば、管理画面から全メンバーに一括配布することもできます。

### Claude Code の場合（いずれか1つでOK）

**方法A — skills CLI（おすすめ）**

[skills.sh](https://skills.sh) のCLIで1行です。Claude Code 以外のエージェント（Codex, Cursor 等）にも対応しています。

```bash
npx skills add wenguangzhao/starter-guide
```

以後のアップデートも1行です（インストール元と内容ハッシュが記録されているため、新しいバージョンがあるときだけ更新されます）：

```bash
npx skills update
```

**方法B — インストールスクリプト（Node.js が入っていない場合の代替）**

Windows（PowerShell を開いて貼り付け）:

```powershell
irm https://raw.githubusercontent.com/wenguangzhao/starter-guide/main/install.ps1 | iex
```

macOS / Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/wenguangzhao/starter-guide/main/install.sh | bash
```

アップデートするときは、同じコマンドをもう一度実行してください（最新版で上書きされます）。

**方法C — 手動コピー**

`skills/uchiawase-first/` フォルダを、そのまま自分の PC の
`~/.claude/skills/uchiawase-first/`（Windows は `C:\Users\<名前>\.claude\skills\uchiawase-first\`）
にコピーするだけです。

> **注意**：方法は1つに統一してください。方法B・Cで入れたスキルは
> `npx skills update` の管理対象外です（CLI は自分でインストールしたものだけを追跡します）。

## 導入後の使い方

何も変わりません。今まで通りに依頼を書いて送るだけです。
情報が足りないとき、AI の方から「着手前に3点だけ確認させてください」と聞いてきます。

- 質問には選択肢が付いています。数秒で答えられます
- **「わからない」と答えて OK** — その場合、お客様への確認メール文面を AI が作ってくれます
- 納品時に「前提としたこと」「検収ポイント」が付いてきます。**そこだけ自分の目で確認**してから提出してください
