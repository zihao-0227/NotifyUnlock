# NotifyUnlock

[![](https://img.shields.io/badge/%E4%B8%BB%E9%A1%B5-NotifyUnlock-blue)](https://github.com/zihao-0227/NotifyUnlock)

NotifyUnlock是一款可以开启部分流氓软件通过系统通知栏发送通知的功能软件，适用于Windows 10及以上系统。

- [背景](#背景)
- [安装](#安装)
- [用法](#用法)
- [原理](#原理)
- [参与贡献方式](#参与贡献方式)
- [贡献人员](#贡献人员)
- [AI生成提示](#ai生成提示)
- [开源协议](#开源协议)

## 背景

参考了[@epcdiy](https://space.bilibili.com/12590)的[《输入法利用系统通知弹广告，还禁止关闭？倒查！》](https://www.bilibili.com/video/BV1ez6nBmEiy)。萌生一个想法：我可以使用PowerShell来自动删除注册表的ShowInSettings项来开启流氓软件在系统中的通知功能。于是就有了这个项目。

## 安装

[![](https://img.shields.io/badge/%E4%B8%8B%E8%BD%BD-NotifyUnlocker.ps1-blue)](https://github.com/zihao-0227/NotifyUnlock/releases/tag/%E6%B5%8B%E8%AF%95%E7%89%88%E6%9C%AC)

在Windows 10及以上操作系统中无需安装，下载NotifyUnlocker.ps1文件后直接运行即可。

## 用法

下载文件后，你可以直接右键单击文件，选择“使用PowerShell运行”，程序将自动提权到管理员权限，并执行相关操作来开启流氓软件的通知功能。

对于使用命令行的用户，你也可以使用管理员权限打开PowerShell，导航到文件所在目录，然后运行以下命令：

```Shell
.\NotifyUnlocker.ps1
```

如果提示执行策略限制，你可以先运行以下命令来允许脚本执行：

```Shell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

输入Y确认更改执行策略后，再次运行NotifyUnlocker.ps1即可。

你也可以打开设置进行策略更改：

>Windows 10：设置 -> 更新和安全 -> 开发者选项 -> PowerShell，将“更改执行策略，以允许本地PowerShell 脚本在未签名的情况下运行。远程脚本需要签名。”的选项打勾。然后点击“应用”即可。

>Windows 11：设置 -> 系统 -> 高级 -> 终端 ->PowerShell ，将“更改执行策略，以允许本地PowerShell 脚本在未签名的情况下运行。远程脚本需要签名。”选项旁边的开关打开即可。

## 原理

NotifyUnlocker.ps1脚本通过修改注册表中的ShowInSettings项来开启流氓软件在系统中的通知功能。具体来说，它会删除注册表中计算机中`\HKEY_CLASSES_ROOT\AppUserModelId\流氓软件注册位置`下与流氓软件相关的ShowInSettings项，从而允许这些软件在系统通知栏中显示发送通知的选项。

当前已添加：`Sogou.Ime.SysToast.Biz`

## 参与贡献方式

[![](https://img.shields.io/badge/%E7%94%B3%E8%AF%B7-Pull%20Request-orange)](https://github.com/zihao-0227/NotifyUnlock/pulls)

提交 [PR](https://github.com/zihao-0227/NotifyUnlock/pulls) 申请，请确保你的代码遵循项目的编码规范，并且包含适当的注释和文档说明。

## 贡献人员

感谢所有贡献的人。

[@sunyctf](https://github.com/sunyctf)（提供了`README.md`的模板）

## AI生成提示

本项目部分代码由人工智能生成。

## 开源协议

[MIT](LICENSE) © 2026 ZikiaH Sun
