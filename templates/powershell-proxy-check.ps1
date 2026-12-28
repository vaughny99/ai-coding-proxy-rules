<#
.SYNOPSIS
  Windows PowerShell 一键检测 AI 编程常用 API 与 GitHub 连通性脚本
  用途：快速定位「浏览器正常、但 Cursor / Claude Code / 终端 curl 报错」问题。

.EXAMPLE
  .\powershell-proxy-check.ps1
  .\powershell-proxy-check.ps1 -ProxyPort 7890
#>

param(
    [int]$ProxyPort = 0
)

if ($ProxyPort -gt 0) {
    $env:HTTP_PROXY = "http://127.0.0.1:$ProxyPort"
    $env:HTTPS_PROXY = "http://127.0.0.1:$ProxyPort"
    Write-Host "[INFO] 已临时设置当前窗口代理: http://127.0.0.1:$ProxyPort" -ForegroundColor Cyan
} else {
    Write-Host "[INFO] 使用当前系统/TUN 网络（如需指定本地端口可传 -ProxyPort 7890）" -ForegroundColor Cyan
}

$targets = @(
    @{ Name = "OpenAI API";    Url = "https://api.openai.com/v1/models"; Expect = "401/200 表示网络与地区正常（403 多为出口地区受限）" },
    @{ Name = "Anthropic API"; Url = "https://api.anthropic.com/v1/messages"; Expect = "401/405 表示网络正常（403 多为香港或受限 IP）" },
    @{ Name = "Gemini API";    Url = "https://generativelanguage.googleapis.com/"; Expect = "404/200 表示网络可达" },
    @{ Name = "Cursor API";    Url = "https://api2.cursor.sh/"; Expect = "任意非 000 状态码表示 TCP/TLS 正常" },
    @{ Name = "GitHub";        Url = "https://github.com/"; Expect = "200 表示 Git 推拉 HTTPS 通畅" }
)

Write-Host ""
foreach ($t in $targets) {
    $out = curl.exe -s -o NUL -w "%{http_code} %{time_total}s" --connect-timeout 6 --max-time 10 $t.Url 2>$null
    if (-not $out -or $out.StartsWith("000")) {
        Write-Host ("[FAIL] {0,-15} -> 超时/无法连接 ({1})" -f $t.Name, $t.Url) -ForegroundColor Red
    } else {
        $color = if ($out.StartsWith("403")) { "Yellow" } else { "Green" }
        Write-Host ("[OK]   {0,-15} -> HTTP {1}  | {2}" -f $t.Name, $out, $t.Expect) -ForegroundColor $color
    }
}

Write-Host ""
Write-Host "完整排障指南：https://aicodingkit.org/guides/cursor-claude-chatgpt-403-routing-guide/" -ForegroundColor DarkGray
