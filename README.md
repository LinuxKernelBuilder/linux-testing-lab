# linux-testing-lab

用 QEMU 启动指定 amd64 内核和 initramfs，在串口上验证本次运行的随机令牌。

运行 `./run.sh bzImage initramfs.cpio.gz serial.log [disk.ext4]`。guest-init 定义了测试协议。仅在 guest 实际输出与本次 nonce 一致的完整行、QEMU 正常退出时通过。独立 CI 使用 Ubuntu runner 内核及 BusyBox，不计作 LFS 启动验收。

## 验证

使用 Ubuntu 24.04。运行 `./test.sh` 执行与 PR 相同的验收。查看 Actions 工件 evidence 获取本次日志、摘要或原始测量结果。

项目原创脚本采用 MIT 许可证。外部软件及被处理的文件保留其上游许可证。
