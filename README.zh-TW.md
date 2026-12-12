# SaaS 多租戶多應用身份平臺 · Flutter 端

[English](README.md) | [简体中文](README.zh-CN.md) | 繁體中文 | [日本語](README.ja.md)

SaaS 多租戶多應用身份平臺的 Flutter 客戶端（Android + Web）。學習路線驅動（roadmap.sh/flutter），需求與 API 基線 = `saas-identity-platform-shared` TypeSpec SSOT；react 倉僅為 UI/互動參照實現。

API 面只認 `saas-identity-platform-shared` TypeSpec 生成物（openapi.yaml → dart-dio client），後端可在 nextjs / springboot / aspnetcore 之間切換。

## 快速開始

```bash
# 0) 中国镜像（PowerShell，用户级 env）
[Environment]::SetEnvironmentVariable('PUB_HOSTED_URL','https://pub.flutter-io.cn','User')
[Environment]::SetEnvironmentVariable('FLUTTER_STORAGE_BASE_URL','https://storage.flutter-io.cn','User')

# 1) 装 Flutter SDK 3.47.6 stable（官方 zip：
#    https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.47.6-stable.zip
#    解压到无空格路径如 %LOCALAPPDATA%\flutter，PATH 加 flutter\bin）
flutter doctor

# 2) 平台目录（一次；pubspec 不会被覆盖，git diff review；fresh clone 本仓后即在仓库根，无需 cd）
flutter create --platforms=android,web --project-name saas_identity_platform_flutter .

# 3) 依赖
flutter pub get

# 4) 跑起来（web dev 端口钉死 5108——随机端口进不了 CORS 白名单）
flutter run -d chrome --web-port 5108 --dart-define=API_BASE_URL=http://localhost:5101 --dart-define=SAAS_CLIENT_ID=saas-console

# 5) 生成客户端（需 Node+Java+Dart）
bash scripts/gen-shared.sh
```

> Phase 1 起登入需 `SAAS_CLIENT_ID`（本倉 `saas-console`，缺失啟動即崩——硬規則 §1）。
> token 儲存走 `TokenStore` 縫：Android Keystore 級 / **Web 端 localStorage 級**
> （flutter_secure_storage web 實現，與 react 參照同級，聯調正式憑據前知悉）。

## 生產部署

prod = `https://saas-flutter.xiangru.uk`（saas 家族 X08 擴充套件槽位，2026-10-10 啟用）。
形態與 saas-react 同款：CI 構建 Flutter Web release → `nginx:alpine` 靜態容器（容器內 :80）→ VPS `127.0.0.1:5108:80` → nginx vhost 反代。prod 設定由根 `Dockerfile` `--dart-define` 烘焙（`API_BASE_URL=https://saas-nextjs.xiangru.uk` + `SAAS_CLIENT_ID=saas-console`），禁兜底、缺失 fail-fast。

```bash
# tag 即放行：全量回归绿后打（tag 命名铁律 v<X>.<Y>.<Z>-<YYYYMMDD>）
git tag v0.2.1-20261010
git push origin master v0.2.1-20261010   # CI test → 镜像 → VPS → vhost 自渲染，全自动
```

首次設定需 5 個 GitHub secrets（無 app secret）：`DOCKER_USERNAME` / `DOCKER_PASSWORD` / `VPS_HOST` / `VPS_USER` / `VPS_SSH_KEY`。回滾 = VPS 重跑 deploy 指令碼帶舊 tag。

## 功能特性

映象 saas-swift 樹 M00/M01/M04 三模組（F 級 diff 實證與 shared 全樹一致），全部 `规划`（學習路線分期：Phase 1 認證 → Phase 2 租戶列表 → Phase 3 SSO 跳板）。

## 技術棧

| 技術 | 版本 |
| :--- | :--- |
| Flutter | 3.47.6 stable |
| Dart | 3.13.5 |
| 狀態管理 | flutter_riverpod 3.4.3 |
| 網路 | dio 5.11.1 |
| codegen | openapi-generator 7.25.0 dart-dio |
| 目標平臺 | Android + Web（iOS 緩做） |

> 依賴版本與 `version-lock.json` 的 `version_lock` 一致，不引入 lock 外的庫。

## 需求基線

- **需求與 API 基線 = `saas-identity-platform-shared` TypeSpec SSOT**：行為規格讀 `tsp/*.tsp`，API client 只用 shared 倉 `generated/openapi/openapi.yaml` 生成的 dart-dio 程式碼（禁手寫介面層，suite 硬規則 §4）。
- 範圍：M00/M01/M04；M/F 編號沿用 swift 樹（同 shared BASE 雙賬本），便於跨倉對照。
- UI/互動參照：`../saas-identity-platform-react`（參照實現，非基線）。

## 配套書籍及章節對映

> 同一案例倉後續接入其他書籍時，在此節下新增書籍小節。

### 書一《Flutter 從入門到專案實踐》（卷四）

- 書稿定位：xr-know-019，第 28、29、30、31 章正文程式碼塊掛本倉 `source=` 錨點
- 配套版本：`v0.2.2-20261010`（registry 凍結 tag，程式碼以此為準）

| 章 | 章題 | 對應原始檔 |
| :--- | :--- | :--- |
| 28 | 案例二：SaaS 架構與多租戶 | `lib/core/auth/login_page.dart` + `lib/features/tenants/tenants_list_page.dart` + `lib/features/tenants/tenant_detail_page.dart` |
| 29 | 案例二：角色與選單授權 | `lib/features/roles/role_list_page.dart` + `lib/features/roles/role_form_dialog.dart` + `lib/features/roles/role_detail_page.dart` + `lib/features/roles/role_menu_grant_page.dart` + `lib/features/appmenus/menu_tree_page.dart` + `lib/features/appmenus/menu_form_dialog.dart` |
| 30 | 案例二：成員管理與應用整合 | `lib/features/members/member_list_page.dart` + `lib/features/members/member_form_dialog.dart` + `lib/features/members/member_detail_page.dart` + `lib/features/members/assign_member_roles_dialog.dart` + `lib/features/appadmin/client_list_page.dart` + `lib/features/appadmin/client_form_dialog.dart` + `lib/features/appadmin/client_detail_page.dart` + `lib/features/applications/application_list_page.dart` + `lib/features/applications/subscribe_application_dialog.dart` |
| 31 | 案例二：聯調驗收與生產釋出 | — |

## 快速連結

- [CLAUDE.md](CLAUDE.md) — 開發約定與編碼規範
- [功能規格.md](docs/functions/function-tree.md) — 功能名稱、描述與驗收標準
- [未來開發計劃](PLAN.md) — 待辦與迭代方向
- [更新日誌](CHANGELOG.md) — 版本變更記錄
