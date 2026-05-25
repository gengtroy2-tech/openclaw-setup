# 启动飞书消息监听器
# 保持 stdin 打开，防止 lark-cli 因 stdin EOF 退出

$listenerPath = "C:\Users\Administrator\AppData\Local\nodejs\lark-cli.cmd"

# 创建无名管道保持 stdin 打开
$pipePath = "\\.\pipe\lark-stdin-$(Get-Random)"

# 用 cmd 启动，通过管道保持 stdin
$job = Start-Job -Name "LarkEventListener" -ScriptBlock {
    param($exe)
    # 用 cmd 启动，重定向 stdin 到 NUL（保持打开状态）
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = "cmd.exe"
    $psi.Arguments = "/c `"type NUL & $exe event consume im.message.receive_v1 --as bot`""
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true
    $p = [System.Diagnostics.Process]::Start($psi)
    
    # 读取输出
    $outTask = $p.StandardOutput.ReadToEndAsync()
    $errTask = $p.StandardError.ReadToEndAsync()
    
    # 等待退出
    $p.WaitForExit()
    
    "STDOUT:"
    $outTask.Result
    "STDERR:"
    $errTask.Result
    "EXITCODE: $($p.ExitCode)"
} -ArgumentList $listenerPath

# 等待启动
Start-Sleep 5

# 检查状态
$jobState = $job.State
Write-Host "Job State: $jobState"

# 如果还在运行，输出已接收到的日志
if ($jobState -eq 'Running') {
    $output = Receive-Job $job -Keep -ErrorAction SilentlyContinue
    if ($output) {
        Write-Host "=== Output so far ==="
        $output | ForEach-Object { Write-Host $_ }
    }
    Write-Host "=== Listener running! ==="
} else {
    $output = Receive-Job $job -ErrorAction SilentlyContinue
    Write-Host "=== Job ended ==="
    $output | ForEach-Object { Write-Host $_ }
}
