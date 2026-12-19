# Systemic War Multiplayer Playtest 简体中文补丁（r5）

非官方社区简体中文补丁，适用于 Steam 游戏 **Systemic War Multiplayer Playtest**。
本仓库不包含游戏本体；请先拥有正版游戏。游戏及其素材版权归原开发方所有。

## 界面预览

![游戏内简体中文界面预览](screenshot.png)

## 适用版本

- Steam App：`5283730`
- Steam buildid：`27305273`
- `build.info` 版本：`RtsRelease_pob_4189_0x0.6440.fa5bf36ffa0_rc_il2cpp_strip_m3`
- 补丁编号：`systemic-war-zh-cn-0.6440-r5`

版本不一致时请不要使用，以免游戏无法启动或文本异常。

## 补丁包含什么

- 67 个本地化文件：界面文本改为简体中文；
- 教程/提示所用字体：修复中文教程弹窗缺字不显示的问题；
- 120 条单位/武器/APS 型号昵称中文化（如 `AH-64D Apache` → `AH-64D 阿帕奇`）；
- 主菜单、暂停菜单、设置、退出确认框、RTS 部署界面等硬编码文本汉化。

仍会保留少量英文：纯型号代号/缩写（如 `T-90`、`BMP-2`、`MUSS`、`DIAMANT`）、
RTS 部署界面的 `Ready` 按钮、少量设置标识词和个别短标签（如 `Cost`）。

## 玩家安装方法

### 情况一：Releases 中有完整的 `systemic-war-cn-0.6440-r5-overlay.zip`

1. 完全退出游戏；
2. 从 Releases 下载该 zip；
3. 把 zip 内的 `POB_Data` 文件夹解压到游戏根目录（包含 `POB.exe` 和 `build.info` 的文件夹），覆盖同名文件；
4. 直接启动游戏。

### 情况二：只有本仓库里的分卷文件

GitHub 网页上传普通文件时单文件限制约 25 MB，而完整补丁压缩包约 130 MiB，
因此仓库里把它拆成了 7 个小卷。需要把所有分卷下载到同一个文件夹后合并：

1. 把 `systemic-war-cn-0.6440-r5-overlay.zip.part01` 到 `systemic-war-cn-0.6440-r5-overlay.zip.part07` 全部下载到同一个文件夹；
2. Windows 下双击 `merge_parts.bat`，它会生成完整的 `systemic-war-cn-0.6440-r5-overlay.zip`，并显示 SHA-256；
   - 也可以手动执行：
     `copy /b systemic-war-cn-0.6440-r5-overlay.zip.part01 + ... + systemic-war-cn-0.6440-r5-overlay.zip.part07 systemic-war-cn-0.6440-r5-overlay.zip`
   - macOS/Linux：`cat systemic-war-cn-0.6440-r5-overlay.zip.part* > systemic-war-cn-0.6440-r5-overlay.zip`
3. 用校验和确认文件完整（见下方）；
4. 将生成的 zip 中 `POB_Data` 解压到游戏根目录，覆盖同名文件；
5. 启动游戏。

合并后的 zip 的 SHA-256 应为：

`511992807f6cd26492f2c868950efcc5ed2573d427c177e9ae88bd3227cf5b4d`

各分卷的 SHA-256 见 `SHA256SUMS.txt`。

## 给维护者：如何上传到 GitHub

- **推荐方式**：新建一个 Release，把完整的 `systemic-war-cn-0.6440-r5-overlay.zip`（约 130 MiB）
  直接作为 Release 附件上传。Release 单个附件支持到 2GB，下载也只要一个文件。
  把本 README 放在仓库首页即可。
- **仓库内分卷方式**：如果不方便使用 Releases，可以新建仓库后把本文件夹里的这些文件
  通过 GitHub 网页“Add file → Upload files”直接上传（每卷 20 MiB，低于网页单文件限制）：
  - `README.md`
  - `screenshot.png`
  - `merge_parts.bat`
  - `SHA256SUMS.txt`
  - `systemic-war-cn-0.6440-r5-overlay.zip.part01` … `.part07`
  
  不要把完整的 130 MiB zip 直接提交到仓库：网页上传会被拒绝，普通 git push 也会因单文件超过 100 MB 失败。
- 上传到仓库后，如果同时也在 Releases 放了完整 zip，玩家任选一种下载方式即可。

## 注意事项

- 安装后不要再执行 Steam 的“移动安装文件夹”“验证游戏文件完整性”或游戏更新，否则被覆盖的文件可能被还原；
  出现英文或补丁丢失时重新覆盖一次即可。
- 本包只包含补丁修改过的 72 个游戏文件（压缩后单个 zip + 本说明/合并脚本），没有游戏本体，也没有安装脚本。
- 要恢复英文版，可以在 Steam 中验证游戏文件完整性，或重新安装游戏。
- 本补丁不修改游戏规则、数值、存档或网络同步。
- 本补丁为非官方作品，仅供学习交流；请勿用于商业用途。如权利方要求，请联系删除。
