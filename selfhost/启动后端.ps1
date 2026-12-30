# 启动资源雷达自建后端（端口 8788）
# 管理密码从本机 ADMIN_TOKEN.txt 读取，不要把该文件提交到 GitHub。
$ErrorActionPreference = "Stop"

$root = "C:\Users\longc\freebie-radar-selfhost"
$nodeDir = Join-Path $root "node\node-v24.24.0-win-x64"
$proj = Join-Path $root "src\Resource-radar-1.16.3"
$tokenFile = Join-Path $root "ADMIN_TOKEN.txt"

if (-not (Test-Path $tokenFile)) {
  throw "找不到 ADMIN_TOKEN.txt，请先在本机生成管理密码。"
}

$token = (Get-Content $tokenFile -Raw).Trim()
$env:Path = "$nodeDir;" + $env:Path
$env:PORT = "8788"
$env:HOST = "0.0.0.0"
$env:DATABASE_PATH = "./data/radar.db"
$env:TZ = "Asia/Shanghai"
$env:SITE_MODE = "selfhost"
$env:ADMIN_TOKEN = $token
$env:ENABLE_SCHEDULER = "true"
$env:PUSH_CHANNEL = "none"
$env:NODE_ENV = "production"

Set-Location $proj
Write-Host "资源雷达后端启动中：http://127.0.0.1:8788"
& "$nodeDir\node.exe" --no-warnings --import tsx src/server/index.ts
