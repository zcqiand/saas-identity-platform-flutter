# 更新日志

## v0.2.2 — 2026-10-10

- 首航修复：Dockerfile 加 `git config --global --add safe.directory /opt/flutter`——
  tarball 属主 uid ≠ 容器运行用户触发 git dubious ownership，`flutter --version` 崩
  连带版本断言误红（v0.2.1 废 tag 留红无实害，规约禁删覆盖）

## v0.2.1 — 2026-10-10

- prod 部署链启用（X08 扩展槽位）：`https://saas-flutter.xiangru.uk`——Dockerfile（官方 tarball builder 3.47.6 + dart-define 烘焙 + 烘焙断言）、nginx.conf、deploy/ 五件套、首条 CI（test 四门对齐 harness + tag 触发 deploy）
- 家族约定同步：X08 行进 deploy 链（saas.md + multi-repo-family.md §6/§6.1 两处同 commit）；5 后端 deploy 脚本 CORS 追加 prod origin

## v0.2.0 — 2026-10-05

- M01 认证 Phase 1：密码直登（/auth/login，clientId 门 SAAS_CLIENT_ID）、token 安全存储（TokenStore 缝：SecureTokenStore/InMemory）、401 会话失效（SessionGuard 缝）、登出（best-effort+清必达）、登录页（@entry M01.F04.I03）
- 锚 M01.F04.I01 / I03 / I06 挂 trace；树三 ID 推进开发中
- 依赖：flutter_secure_storage 11.2.0 / http_mock_adapter 0.6.1（version-lock 钉死）

## v0.1.0 — 2026-10-04

- Phase 0a 骨架：flutter 栈档接入 + Flutter 3.47.6 壳 + 树镜像（M00/M01/M04 全规划）+ 门禁 L0/L5 绿

## [Unreleased]

- refactor(contract): 2026-12-08 人裁①③批回放——invitations 退役 + oauth authorize
  scope 必填（shared 0aa9bf7，gen-shared 重放 shared HEAD 0aa9bf7）：
  - 生成面：`TenantMembersInviteTenantUser*` 客户端与 `TenantMembersInviteTenantUserRequest` /
    `TenantMember` / `TenantMemberView` 模型删除；`admin_users_api` +
    `AdminUsersListSysUsers200Response` 生成件首次入库（漏同步 op 随批拉进，暂无消费面）；
    `AuthorizeCodeRequest.scope` 改必填（@minLength 1）
  - 手写面：`member_invite_dialog.dart` 删除（I06 邀请 UI）；`member_list_page.dart`
    删 import + `_openInvite` + AppBar 邀请入口；`tenant_members_test.dart` 删 I06
    测试与 import；`tenant_fixtures.dart` 删 `inviteViewJson`
  - docs：REQ-2026-013 影响面表补勘误注记（I06 验收链收窄为 I01-I05、I08；
    I07 改判废弃非规划；AC-3 随注）
  - 树镜像 I06/I07 废弃提案已预置 `.state/tree-change.json`（approved=false，
    废弃类人裁通道，待人 `--approve`）
  - 门禁 L0-L5 全绿
- docs+tree(req): REQ-2026-013 验收收口批 GA 翻转收官（2026-12-08 用户签收
  「人工验收通过」）——① 8 份 REQ（004~008/010/011/012）各补「人工验收记录
  （GA 前置锚）」节：批①②③ live 探针 37 行机器证据（M00 18/19+M01 4/4+
  M04 15/15，对端 nextjs:5101，证据 `_work/acceptance-batch1/evidence-m00.md`）；
  ② 树 GA 翻转 45 行（37 I + 8 F）开发中→已上线，一提案一写一焚（tree-change
  audit applied_at 2026-12-08T09:14）；**不翻四行**：M00.F02.I06（nextjs 缺
  invitations API route 405，基准仓缺陷人裁项）/ M00.F02.I07（待 BASE）/
  M04.F03.I02（裁定不交付）/ M04.F04.I08（批③补角交付中）+ M01.F05（规划）。
  探针副产物三条入人裁清单：① nextjs 缺 POST /members/invitations 路由（405）
  ② nextjs PUT role-menus 无效 menuId→500 应 4xx ③ authorize scope 契约
  optional vs nextjs 必填口径分叉（ADR-0029 类）。全量门禁 L0-L5 绿 exit 0
  （69 条目；软告警「已上线无设计映射」45 项同族既有类）。

- docs+tree(req): REQ-2026-013 澄清收口批（2026-12-08 用户「按推荐」裁决）——
  ① REQ 澄清记录 6 项落档+批次形状修正：核对 git 史与 trace 面发现 38 I 行
  已实现+测试在案（45 ID 全挂锚），追赶批定性为**验收收口批**（T1-T3 验收波
  T4 澄清 ✅）；② 树三提案三写：M01.F04 F 行倒挂两步修正→已上线（REQ-2026-001
  §7 验收记录在案）/ M04.F04.I08 规划→开发中（PLAN-2026-004 已落地，shared
  sys-role-menu.tsp parentId string|null 实证）/ M04.F04 F 行说明勘误挂批③；
  ③ M04.F03.I02 裁定不交付（REQ-2026-012 §4 不在片，行保持规划挂账）。
  L5 绿 exit 0（69 条目）。**M04.F04 说明列「瘦身切片已上线」勘误随批③验收波。**

- docs(req): REQ-2026-013 交付追赶批立项（2026-12-07 人裁「立项 saas-flutter 追赶批」）——
  树 mirror 登记 M01.F05 平台用户管理 F 行+I01（shared REQ-2026-038，ADR-0042 免批，
  状态=规划）+ REQ 文档（原话照抄+澄清记录 6 项+三批切片 T1-T4 拆解+功能影响
  新增 2/变更 53/删除 0）+ requirements README 台账补 013 行（001-012 存量未回填注记）。
  L5 绿 exit 0（69 条目完整）。**本批仅文档，未动 src/；51 开发中行交付随批次推进。**
  开放澄清 6 项待人裁（M01.F04 F 行倒挂/M04.F04 状态列 vs REQ-2026-011/I02 消费面
  形状/PLAN-2026-004 阻塞/I07 是否含/切分确认）。

- chore(rename): 系统显示名统一（suite 全家族批）——「实验室管理系统」→「建筑工程实验室管理系统」；「身份平台」名称位（标题/品牌/包描述/UI 标签）→「SaaS 多租户多应用身份平台」，行文短称保留。同批兄弟仓同节奏提交。
