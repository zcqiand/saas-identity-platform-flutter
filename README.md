# SaaS Multi-Tenant Multi-Application Identity Platform · Flutter Client

English | [简体中文](README.zh-CN.md) | [繁體中文](README.zh-TW.md) | [日本語](README.ja.md)

Flutter client of the SaaS multi-tenant multi-application identity platform (Android + Web). Learning-roadmap driven (roadmap.sh/flutter); requirements and API baseline = `saas-identity-platform-shared` TypeSpec SSOT; the react repo serves only as a UI/interaction reference implementation.

The API surface recognizes only artifacts generated from the `saas-identity-platform-shared` TypeSpec (openapi.yaml → dart-dio client); the backend can be swapped between nextjs / springboot / aspnetcore.

## Quick Start

```bash
# 0) China mirror (PowerShell, user-level env)
[Environment]::SetEnvironmentVariable('PUB_HOSTED_URL','https://pub.flutter-io.cn','User')
[Environment]::SetEnvironmentVariable('FLUTTER_STORAGE_BASE_URL','https://storage.flutter-io.cn','User')

# 1) Install Flutter SDK 3.47.6 stable (official zip:
#    https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.47.6-stable.zip
#    extract to a space-free path such as %LOCALAPPDATA%\flutter, add flutter\bin to PATH)
flutter doctor

# 2) Platform directory (once; pubspec will not be overwritten, review via git diff; after a fresh clone of this repo you are already at the repo root, no cd needed)
flutter create --platforms=android,web --project-name saas_identity_platform_flutter .

# 3) Dependencies
flutter pub get

# 4) Run it (web dev port pinned to 5108 — random ports cannot get into the CORS whitelist)
flutter run -d chrome --web-port 5108 --dart-define=API_BASE_URL=http://localhost:5101 --dart-define=SAAS_CLIENT_ID=saas-console

# 5) Generate client (requires Node+Java+Dart)
bash scripts/gen-shared.sh
```

> From Phase 1 on, login requires `SAAS_CLIENT_ID` (`saas-console` in this repo; missing it crashes at startup — hard rule §1).
> Token storage goes through the `TokenStore` seam: Android Keystore level / **Web-side localStorage level**
> (flutter_secure_storage web implementation, same tier as the react reference; be aware of this before testing with real credentials).

## Production Deployment

prod = `https://saas-flutter.xiangru.uk` (saas family X08 extension slot, enabled 2026-10-10).
Same shape as saas-react: CI builds the Flutter Web release → `nginx:alpine` static container (:80 inside the container) → VPS `127.0.0.1:5108:80` → nginx vhost reverse proxy. The prod configuration is baked into the root `Dockerfile` via `--dart-define` (`API_BASE_URL=https://saas-nextjs.xiangru.uk` + `SAAS_CLIENT_ID=saas-console`); no fallback allowed, fail-fast when missing.

```bash
# A tag is the release signal: tag after the full regression is green (tag naming hard rule v<X>.<Y>.<Z>-<YYYYMMDD>)
git tag v0.2.1-20261010
git push origin master v0.2.1-20261010   # CI test → image → VPS → vhost self-rendering, fully automatic
```

First-time setup needs 5 GitHub secrets (no app secret): `DOCKER_USERNAME` / `DOCKER_PASSWORD` / `VPS_HOST` / `VPS_USER` / `VPS_SSH_KEY`. Rollback = re-run the deploy script on the VPS with the old tag.

## Features

Mirrors the saas-swift tree's three modules M00/M01/M04 (F-level diff confirms full-tree consistency with shared), all `规划` (planned; learning-roadmap phases: Phase 1 authentication → Phase 2 tenant list → Phase 3 SSO springboard).

## Tech Stack

| Tech | Version |
| :--- | :--- |
| Flutter | 3.47.6 stable |
| Dart | 3.13.5 |
| State management | flutter_riverpod 3.4.3 |
| Networking | dio 5.11.1 |
| codegen | openapi-generator 7.25.0 dart-dio |
| Target platforms | Android + Web (iOS deferred) |

> Dependency versions match `version_lock` in `version-lock.json`; do not introduce libraries outside the lock.

## Requirements Baseline

- **Requirements and API baseline = `saas-identity-platform-shared` TypeSpec SSOT**: read behavior specs from `tsp/*.tsp`; the API client uses only dart-dio code generated from the shared repo's `generated/openapi/openapi.yaml` (hand-written interface layers forbidden, suite hard rule §4).
- Scope: M00/M01/M04; M/F numbering follows the swift tree (same shared BASE dual ledger) for easy cross-repo comparison.
- UI/interaction reference: `../saas-identity-platform-react` (reference implementation, not the baseline).

## Companion Book & Chapter Mapping

> When the same case repo is later connected to other books, add a book subsection under this section.

### Book 1: "Flutter: From Basics to Real-World Projects" (Volume 4)

- Book positioning: xr-know-019; the body code blocks of Chapters 28, 29, 30 and 31 carry `source=` anchors to this repo
- Companion version: `v0.2.2-20261010` (registry frozen tag; the code is governed by it)

| Chapter | Chapter title | Source files |
| :--- | :--- | :--- |
| 28 | Case 2: SaaS architecture and multi-tenancy | `lib/core/auth/login_page.dart` + `lib/features/tenants/tenants_list_page.dart` + `lib/features/tenants/tenant_detail_page.dart` |
| 29 | Case 2: Role and menu authorization | `lib/features/roles/role_list_page.dart` + `lib/features/roles/role_form_dialog.dart` + `lib/features/roles/role_detail_page.dart` + `lib/features/roles/role_menu_grant_page.dart` + `lib/features/appmenus/menu_tree_page.dart` + `lib/features/appmenus/menu_form_dialog.dart` |
| 30 | Case 2: Member management and application integration | `lib/features/members/member_list_page.dart` + `lib/features/members/member_form_dialog.dart` + `lib/features/members/member_detail_page.dart` + `lib/features/members/assign_member_roles_dialog.dart` + `lib/features/appadmin/client_list_page.dart` + `lib/features/appadmin/client_form_dialog.dart` + `lib/features/appadmin/client_detail_page.dart` + `lib/features/applications/application_list_page.dart` + `lib/features/applications/subscribe_application_dialog.dart` |
| 31 | Case 2: Joint acceptance testing and production release | — |

## Quick Links

- [CLAUDE.md](CLAUDE.md) — development conventions and coding standards
- [Function spec](docs/functions/function-tree.md) — feature names, descriptions and acceptance criteria
- [Future plans](PLAN.md) — backlog and iteration direction
- [Changelog](CHANGELOG.md) — version change history
