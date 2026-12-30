# Changelog

## 2026-12-30

### Changed

- `7cf85e2 refactor(week2): remove legacy photo player`：移除旧图片播放器的页面、组件、模型、示例资源与旧文档，清理 P0 探针和临时验证目录，为 Game Gallery 留出干净的正式工程。

### Added

- `9ede6fc feat(week2): build the Game Gallery waterfall showcase`：重构 Game Gallery 为正式单页应用。
  - 新增 `Game` 模型、16 条静态作品数据、16 张本地原创 SVG 封面。
  - 新增 `FeaturedBanner`、`FeaturedStrip`、`GalleryFeed`、`GameCard` 组件与新的 `Index` 页面。
  - 采用 `List + ListItemGroup` 原生吸顶、横向 `Scroll + ForEach`、`WaterFlow + LazyForEach + FlowItem`，使用 `PARENT_FIRST / SELF_FIRST` 双向嵌套滚动与响应区域扩展协调从组头起滑的手势。
  - 更新应用名称为 Game Gallery，设置深色窗口背景、状态栏与导航栏颜色。
- 初始化 `README.md`、`REQUIREMENTS.md`、`TESTCASE.md`、`CHANGELOG.md` 四份项目文档。

### Verification

- Debug 未签名 HAP 构建成功（仅未配置签名的非阻断警告），Lint 无 error。
- Phone26 API 26 上安装运行成功；已实测首屏、精选横滑、整页纵滚、双列瀑布流、组头吸顶/解除吸附、从组头下拉、16 个作品及末项完整显示。
- 正式指定素材、真机、横屏多尺寸、无障碍与性能专项未验证，详见 `TESTCASE.md`。
