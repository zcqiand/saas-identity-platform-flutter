# SaaS マルチテナント・マルチアプリケーション ID プラットフォーム · Flutter クライアント

[English](README.md) | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | 日本語

SaaS マルチテナント・マルチアプリケーション ID プラットフォームの Flutter クライアント(Android + Web)。学習ロードマップ駆動(roadmap.sh/flutter)。要件と API ベースライン = `saas-identity-platform-shared` TypeSpec SSOT。react リポジトリは UI/インタラクションの参照実装にすぎません。

API 面は `saas-identity-platform-shared` の TypeSpec 生成物のみを認識します(openapi.yaml → dart-dio client)。バックエンドは nextjs / springboot / aspnetcore の間で切り替え可能です。

## クイックスタート

```bash
# 0) 中国ミラー(PowerShell、ユーザーレベル env)
[Environment]::SetEnvironmentVariable('PUB_HOSTED_URL','https://pub.flutter-io.cn','User')
[Environment]::SetEnvironmentVariable('FLUTTER_STORAGE_BASE_URL','https://storage.flutter-io.cn','User')

# 1) Flutter SDK 3.47.6 stable をインストール(公式 zip:
#    https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.47.6-stable.zip
#    スペースを含まないパス(例: %LOCALAPPDATA%\flutter)に展開し、PATH に flutter\bin を追加)
flutter doctor

# 2) プラットフォームディレクトリ(一度だけ。pubspec は上書きされないので git diff でレビュー。本リポジトリを fresh clone した時点でリポジトリルートにいるため cd 不要)
flutter create --platforms=android,web --project-name saas_identity_platform_flutter .

# 3) 依存関係
flutter pub get

# 4) 起動(web dev ポートは 5108 に固定——ランダムポートは CORS ホワイトリストに入れない)
flutter run -d chrome --web-port 5108 --dart-define=API_BASE_URL=http://localhost:5101 --dart-define=SAAS_CLIENT_ID=saas-console

# 5) クライアント生成(Node+Java+Dart が必要)
bash scripts/gen-shared.sh
```

> Phase 1 以降、ログインには `SAAS_CLIENT_ID` が必要です(本リポジトリでは `saas-console`。欠落時は起動即クラッシュ——ハードルール §1)。
> トークン保存は `TokenStore` シームを経由します:Android は Keystore レベル / **Web 側は localStorage レベル**
> (flutter_secure_storage の web 実装。react 参照と同レベル。正式な資格情報での結合テスト前にご確認ください)。

## 本番デプロイ

prod = `https://saas-flutter.xiangru.uk`(saas ファミリー X08 拡張スロット、2026-10-10 有効化)。
構成は saas-react と同型:CI が Flutter Web release をビルド → `nginx:alpine` 静的コンテナ(コンテナ内 :80)→ VPS `127.0.0.1:5108:80` → nginx vhost リバースプロキシ。prod 設定はルート `Dockerfile` の `--dart-define` で焼き込み(`API_BASE_URL=https://saas-nextjs.xiangru.uk` + `SAAS_CLIENT_ID=saas-console`)。フォールバック禁止、欠落時は fail-fast。

```bash
# タグがリリース許可:全量リグレッションが緑になってから打つ(タグ命名鉄則 v<X>.<Y>.<Z>-<YYYYMMDD>)
git tag v0.2.1-20261010
git push origin master v0.2.1-20261010   # CI test → イメージ → VPS → vhost 自己描画、全自動
```

初回設定には GitHub secrets が 5 つ必要(app secret は不要):`DOCKER_USERNAME` / `DOCKER_PASSWORD` / `VPS_HOST` / `VPS_USER` / `VPS_SSH_KEY`。ロールバック = VPS で deploy スクリプトを旧タグ付きで再実行。

## 機能特性

saas-swift ツリーの M00/M01/M04 三モジュールをミラー(F レベル diff で shared と全ツリー一致を実証)。すべて `规划`(`計画中` ステータス。学習ロードマップ分期:Phase 1 認証 → Phase 2 テナント一覧 → Phase 3 SSO 踏み台)。

## 技術スタック

| 技術 | バージョン |
| :--- | :--- |
| Flutter | 3.47.6 stable |
| Dart | 3.13.5 |
| 状態管理 | flutter_riverpod 3.4.3 |
| ネットワーク | dio 5.11.1 |
| codegen | openapi-generator 7.25.0 dart-dio |
| 対象プラットフォーム | Android + Web(iOS は見送り) |

> 依存バージョンは `version-lock.json` の `version_lock` と一致させており、lock 外のライブラリは導入しません。

## 要件ベースライン

- **要件と API ベースライン = `saas-identity-platform-shared` TypeSpec SSOT**:振る舞い仕様は `tsp/*.tsp` を読み、API クライアントは shared リポジトリの `generated/openapi/openapi.yaml` から生成された dart-dio コードのみを使用(手書きインターフェース層禁止、suite ハードルール §4)。
- スコープ:M00/M01/M04。M/F 番号は swift ツリーを踏襲(同一 shared BASE の二重台帳)し、リポジトリ間の突き合わせを容易にしています。
- UI/インタラクション参照:`../saas-identity-platform-react`(参照実装でありベースラインではない)。

## 関連書籍および章マッピング

> 同一ケースリポジトリに今後他の書籍を接続する場合は、この節の下に書籍小節を追加してください。

### 書一『Flutter 基礎から実プロジェクトまで』(巻四)

- 書籍位置づけ:xr-know-019。第 28・29・30・31 章の本文コードブロックが本リポジトリの `source=` アンカーに紐付け
- 関連バージョン:`v0.2.2-20261010`(registry 凍結タグ。コードはこれに準拠)

| 章 | 章題 | 対応ソースファイル |
| :--- | :--- | :--- |
| 28 | ケース二:SaaS アーキテクチャとマルチテナント | `lib/core/auth/login_page.dart` + `lib/features/tenants/tenants_list_page.dart` + `lib/features/tenants/tenant_detail_page.dart` |
| 29 | ケース二:ロールとメニュー認可 | `lib/features/roles/role_list_page.dart` + `lib/features/roles/role_form_dialog.dart` + `lib/features/roles/role_detail_page.dart` + `lib/features/roles/role_menu_grant_page.dart` + `lib/features/appmenus/menu_tree_page.dart` + `lib/features/appmenus/menu_form_dialog.dart` |
| 30 | ケース二:メンバー管理とアプリケーション統合 | `lib/features/members/member_list_page.dart` + `lib/features/members/member_form_dialog.dart` + `lib/features/members/member_detail_page.dart` + `lib/features/members/assign_member_roles_dialog.dart` + `lib/features/appadmin/client_list_page.dart` + `lib/features/appadmin/client_form_dialog.dart` + `lib/features/appadmin/client_detail_page.dart` + `lib/features/applications/application_list_page.dart` + `lib/features/applications/subscribe_application_dialog.dart` |
| 31 | ケース二:結合検収と本番リリース | — |

## クイックリンク

- [CLAUDE.md](CLAUDE.md) — 開発規約とコーディング規範
- [機能仕様](docs/functions/function-tree.md) — 機能名・説明・受入基準
- [今後の開発計画](PLAN.md) — TODO とイテレーション方針
- [更新履歴](CHANGELOG.md) — バージョン変更記録
