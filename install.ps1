# RepoAnalyzer installer (Windows).
#
#   irm https://raw.githubusercontent.com/RevvLabs/RepoAnalyzer/master/install.ps1 | iex
#
# To choose a target, set it first:
#   $env:REPOANALYZER_TARGET = 'antigravity'   # antigravity | claude | copilot | all
#   $env:REPOANALYZER_DIR = "$HOME\.agents\skills"   # or: any Agent Skills folder
#   $env:REPOANALYZER_WORKSPACE = '1'          # Antigravity: install into .\.agents\skills

& {
    $ErrorActionPreference = 'Stop'
    $repo = 'RevvLabs/RepoAnalyzer'
    $plugin = 'repo-analyze@repo-analyze'
    $target = $env:REPOANALYZER_TARGET
    $temp = Join-Path ([IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString())

    function Test-Tool($name) { [bool](Get-Command $name -ErrorAction SilentlyContinue) }

    function Get-Asset($suffix) {
        $release = Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest"
        $asset = $release.assets | Where-Object { $_.name.EndsWith($suffix) } | Select-Object -First 1
        if (-not $asset) { throw "No '$suffix' file in the latest release of $repo" }
        $path = Join-Path $temp $asset.name
        Invoke-WebRequest $asset.browser_download_url -OutFile $path -UseBasicParsing
        $path
    }

    function Install-Claude {
        if (-not (Test-Tool claude)) { throw "'claude' not found. Install Claude Code first: https://code.claude.com" }
        Write-Host '==> Claude Code'
        # 'add' fails harmlessly when the marketplace is already registered.
        try { claude plugin marketplace add $repo } catch { Write-Host $_ }
        claude plugin marketplace update repo-analyze
        claude plugin install $plugin
        claude plugin update $plugin
        if ($LASTEXITCODE -ne 0) { throw 'Claude Code plugin install failed' }
    }

    function Install-Copilot {
        if (-not (Test-Tool code)) { throw "'code' not found. Add VS Code to PATH first." }
        Write-Host '==> GitHub Copilot (VS Code)'
        code --install-extension (Get-Asset '.vsix') --force
        if ($LASTEXITCODE -ne 0) { throw 'VS Code extension install failed' }
    }

    # Unpack the skill into $root\repo-analyze, replacing an older copy.
    function Install-Skill($root) {
        $unpacked = Join-Path $temp 'skill'
        Expand-Archive (Get-Asset '.zip') -DestinationPath $unpacked -Force
        $source = Join-Path $unpacked 'repo-analyze'
        if (-not (Test-Path (Join-Path $source 'SKILL.md'))) { throw 'Unexpected archive layout' }
        $destination = Join-Path $root 'repo-analyze'
        New-Item -ItemType Directory -Force -Path $root | Out-Null
        if (Test-Path $destination) { Remove-Item $destination -Recurse -Force }
        Copy-Item $source $destination -Recurse
        Write-Host "Installed to $destination"
    }

    function Install-Antigravity {
        Write-Host '==> Antigravity'
        if ($env:REPOANALYZER_WORKSPACE) {
            Install-Skill (Join-Path (Get-Location).Path '.agents\skills')
        } else {
            Install-Skill (Join-Path $HOME '.gemini\config\skills')
        }
    }

    New-Item -ItemType Directory -Force -Path $temp | Out-Null
    try {
        if ($env:REPOANALYZER_DIR) {
            if ($target) { throw 'Set REPOANALYZER_TARGET or REPOANALYZER_DIR, not both.' }
            Install-Skill $env:REPOANALYZER_DIR
            Write-Host 'Done. Restart your assistant, then ask it to analyze the repository.'
            return
        }
        switch ($target) {
            'claude' { Install-Claude }
            'copilot' { Install-Copilot }
            'antigravity' { Install-Antigravity }
            'all' { Install-Claude; Install-Copilot; Install-Antigravity }
            { -not $_ } {
                $found = $false
                if (Test-Tool claude) { Install-Claude; $found = $true }
                if (Test-Tool code) { Install-Copilot; $found = $true }
                if ((Test-Tool agy) -or (Test-Tool antigravity) -or (Test-Path (Join-Path $HOME '.gemini'))) {
                    Install-Antigravity; $found = $true
                }
                if (-not $found) { throw 'No supported tool detected. Set $env:REPOANALYZER_TARGET.' }
            }
            default { throw "Unknown target '$target'. Use claude, copilot, antigravity or all." }
        }
        Write-Host 'Done. Restart your assistant, then ask it to analyze the repository (or run /repo-analyze where supported).'
    } finally {
        Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue
    }
}
