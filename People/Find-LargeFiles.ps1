# 查找大于指定大小(默认30MB)的单个文件
param(
    [string]$Path      = ".",    # 搜索路径,默认当前目录
    [double]$MinSizeMB = 30      # 文件大小阈值(MB)
)

if (-not (Test-Path -LiteralPath $Path)) {
    Write-Error "路径不存在: $Path"
    exit 1
}

$threshold = $MinSizeMB * 1MB
Write-Host "正在搜索 $Path 下大于 $MinSizeMB MB 的文件..." -ForegroundColor Cyan

# -Force 包含隐藏/系统文件; 无权限目录自动跳过
$files = Get-ChildItem -LiteralPath $Path -Recurse -File -Force -ErrorAction SilentlyContinue |
    Where-Object { $_.Length -gt $threshold } |
    Sort-Object Length -Descending

if ($files) {
    $files | Select-Object `
        @{Name = "SizeMB";  Expression = { [math]::Round($_.Length / 1MB, 2) }},
        @{Name = "LastWriteTime"; Expression = { $_.LastWriteTime }},
        FullName |
        Format-Table -AutoSize

    $totalMB = [math]::Round(($files | Measure-Object Length -Sum).Sum / 1MB, 2)
    Write-Host ("共找到 {0} 个文件, 合计 {1} MB" -f $files.Count, $totalMB) -ForegroundColor Green
} else {
    Write-Host "未找到大于 $MinSizeMB MB 的文件" -ForegroundColor Yellow
}
