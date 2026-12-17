LorX 0.28.0 / Windows x64 / protocol 20

部署
1. 将整个压缩包复制到内网，核对外部提供的 ZIP SHA-256 后解压至固定的受控目录，如 C:\Tools\LorX。不要仅复制主程序。
2. 如缺少 VC++ 运行库，按公司软件安装流程安装随包的微软 vc_redist.x64.exe（已验证 Microsoft Corporation 签名）。检查虚拟化、Hyper-V、Host Compute Service 和企业应用控制策略。
3. 在解压后的 LorX 目录打开 64 位 PowerShell：
   .\setup.ps1 Check       # 校验文件、启动 CLI、查看两项策略，不注册命令
   .\setup.ps1 Session     # 仅当前窗口启用
   .\setup.ps1 Install     # 当前窗口及当前用户 PATH，其他窗口可注销重新登录后使用
   lorx --version
   lorx template ls -a
   lorx ls
   .\setup.ps1 Remove      # 移除本目录的 PATH 项，不删除数据；移动目录前执行
也可直接用 .\bin\lorx.exe --help。Git Bash 可手动 source ./completion/lorx.bash。
遵守企业脚本签名策略。清单用于校验传输完整性，不代替签名。

迁移边界
- 新命令为 lorx。原生帮助、版本、错误仍可能显示 lor；示例中首个 lor 换成 lorx。保留两个配套程序名供内部调用。不注册旧命令、不卸载原版。不是独立的数据或服务命名空间，避免两版同时操作同一沙箱。
- 模板仓库固定为 https://zot.hsbc-12291904-engdcldctrl-dev.dev.gcp.cloud.uk.hsbc 。部署前确认内网 DNS、证书信任、访问授权和模板可用性。不同仓库需要针对目标仓库重新构建并签名。未改网络或遥测配置，未验证离线启动虚拟机。
- 本机模板与沙箱列表均为空。包不含镜像、密钥、用户数据或 Windows 虚拟化组件。不是完整离线虚拟机环境。
- 修改版允许从 C 盘选择挂载源，并非自动挂载全盘。仅挂载所需项目目录。主程序和 supervisor 原厂签名校验失败，正式部署前需企业审核和签名；重新签名后更新清单及 ZIP 摘要。

原版与修改版对比（fc /b 和 SHA-256 实测）
lor.exe：文件偏移 0x149 校验和字节 0B→02，0x4BC6A1 字节 0C→03。
lor-supervisor.exe：0x159 校验和字节 27→1E，0x1E0771 字节 0C→03。
策略实测：permitted-host-roots 从 C:\workspace 变为 C:\。模板仓库限制仍在。
lor-otel.exe、两份系统管理脚本和原 Bash 补全完全一致。修改版新增 patch-lorica.ps1 和 PATCH-NOTES.md。
本包直接复制修改版主程序并改名，配套程序字节不变。用 setup.ps1 代替旧 MSI 集成，不带原补丁脚本及系统级管理脚本，避免影响原版。补全改为绑定 lorx、lorx.exe。
