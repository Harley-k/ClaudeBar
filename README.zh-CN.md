# ClaudeBar 简体中文分支

基于上游 ClaudeBar v0.5.30。该分支只改 macOS 界面的显示文案，不改用量接口、账号凭据、计费、额度或持久化数据。上游许可证见 [LICENSE](LICENSE)。

## 使用与当前范围

在 macOS 的「系统设置 → 通用 → 语言与地区」选择简体中文；如仅对 ClaudeBar 使用中文，可在同页的「应用程序」里为 ClaudeBar 选择简体中文，然后重开应用。未翻译的文案回退英文，服务商与模型名称保留原名。

本次覆盖菜单主入口、常用额度卡片及状态、设置导航和通用／外观／菜单栏／服务商／同步与提醒等常用设置。部分服务商返回的说明、错误、用量历史和专题页面仍可能显示英文。

国内智谱：在「设置 → 服务商 → Z.ai」内将平台选为「智谱国内版（open.bigmodel.cn）」。根据 [上游 Z.ai 设置说明](docs/providers/zai/README.md) 在应用内配置自己的 Coding Plan 密钥。不要把密钥写入 GitHub。

## 构建与验收

本分支不改已安装的官方公证版。源码构建方法见 [CONTRIBUTING.md](CONTRIBUTING.md)。建议先使用独立 Bundle ID 的 Debug 构建，关闭官方版的菜单栏窗口再验证英文和简体中文界面。本分支不提供已签名或公证的安装包。

本地轻量回归（不联网、不会读取额度）：

```sh
bash scripts/check-zh-hans.sh
```
