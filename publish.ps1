param(
    [string]$Owner = "mybrain-naozi",
    [string]$Repository = "yanyejingdu-showcase"
)

$ErrorActionPreference = "Stop"

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    throw "GitHub CLI (gh) was not found. Install it before publishing."
}

gh auth status --hostname github.com | Out-Host
if ($LASTEXITCODE -ne 0) {
    throw "GitHub CLI is not authenticated. Run: gh auth login --hostname github.com --web"
}

$login = (gh api user --jq .login).Trim()
if ($LASTEXITCODE -ne 0 -or -not $login) {
    throw "Unable to read the current GitHub account."
}
if ($login -ne $Owner) {
    throw "Authenticated as '$login', but the target owner is '$Owner'. Publishing was stopped."
}

$fullName = "$Owner/$Repository"
$repoExists = $true
$null = gh repo view $fullName --json name 2>$null
if ($LASTEXITCODE -ne 0) {
    $repoExists = $false
}

if (-not $repoExists) {
    gh repo create $fullName `
        --public `
        --source . `
        --remote origin `
        --description "Yanye Jingdu - an AI paper reading WeChat Mini Program"
    if ($LASTEXITCODE -ne 0) {
        throw "Failed to create the GitHub repository."
    }
} elseif (-not (git remote get-url origin 2>$null)) {
    git remote add origin "https://github.com/$fullName.git"
}

git push -u origin main
if ($LASTEXITCODE -ne 0) {
    throw "Failed to push the main branch."
}

git push origin --tags
gh repo edit $fullName `
    --enable-issues `
    --description "Yanye Jingdu - an AI paper reading WeChat Mini Program" `
    --add-topic wechat-mini-program `
    --add-topic rag `
    --add-topic pdf `
    --add-topic multimodal-ai `
    --add-topic research-tools

Write-Host "Published: https://github.com/$fullName" -ForegroundColor Green
