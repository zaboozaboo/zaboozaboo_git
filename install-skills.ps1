# Windows용 전역 설치: .agents\skills 의 스킬을 Claude Code와 Codex가 같이 쓰게 합니다.
#   원본  : %USERPROFILE%\.agents\skills\<스킬>   (Codex가 읽음)
#   연결  : %USERPROFILE%\.claude\skills\<스킬>   (정션, Claude Code가 읽음, 관리자 권한 불필요)
# 사용법 (저장소 폴더에서): powershell -ExecutionPolicy Bypass -File .\install-skills.ps1
$ErrorActionPreference = 'Stop'
$src    = Join-Path $PSScriptRoot '.agents\skills'
$shared = Join-Path $env:USERPROFILE '.agents\skills'
$claude = Join-Path $env:USERPROFILE '.claude\skills'
New-Item -ItemType Directory -Force -Path $shared, $claude | Out-Null

foreach ($d in Get-ChildItem -Path $src -Directory) {
    $dst  = Join-Path $shared $d.Name
    $link = Join-Path $claude $d.Name
    if (Test-Path $link) { cmd /c rmdir "$link" 2>$null; if (Test-Path $link) { Remove-Item -Recurse -Force $link } }
    if (Test-Path $dst)  { Remove-Item -Recurse -Force $dst }
    Copy-Item -Recurse -Force $d.FullName $dst
    New-Item -ItemType Junction -Path $link -Target $dst | Out-Null
    Write-Host "installed: $($d.Name)"
}

# 과금 차단: 이미지 생성은 ChatGPT 구독(codex)만 사용
[Environment]::SetEnvironmentVariable('PIXELTAMER_BACKEND', 'codex', 'User')
$env:PIXELTAMER_BACKEND = 'codex'
Write-Host "PIXELTAMER_BACKEND=codex (사용자 환경변수로 저장)"

Write-Host ""
Write-Host "== 과금 점검 =="
foreach ($scope in 'User', 'Machine', 'Process') {
    if ([Environment]::GetEnvironmentVariable('OPENAI_API_KEY', $scope)) {
        Write-Warning "OPENAI_API_KEY 가 $scope 환경변수에 있습니다. 종량제 과금 위험: 직접 확인 후 삭제를 결정하세요."
    }
}
if (Get-Command codex -ErrorAction SilentlyContinue) {
    $status = (codex login status 2>&1 | Out-String).Trim()
    Write-Host "codex login status: $status"
    if ($status -notmatch 'ChatGPT') {
        Write-Warning "Codex가 ChatGPT 계정으로 로그인돼 있지 않습니다. 'codex logout' 후 'codex login' 으로 ChatGPT 로그인하세요."
    }
} else {
    Write-Warning "codex 가 없습니다: npm install -g @openai/codex 후 codex login"
}
if (-not (Get-Command bash -ErrorAction SilentlyContinue)) {
    Write-Warning "bash 가 없습니다. pixeltamer(Claude에서 GPT 이미지 생성)에는 Git for Windows의 Git Bash가 필요합니다."
}
Write-Host "Python 패키지: python -m pip install pillow"
