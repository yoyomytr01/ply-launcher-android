$ErrorActionPreference = "Stop"
$base = "D:\PlyLauncher-Android\build\amethyst-decompiled\smali"

function Count-Occ([string]$text, [string]$needle) {
    $count = 0; $idx = 0
    while ($true) {
        $idx = $text.IndexOf($needle, $idx, [System.StringComparison]::Ordinal)
        if ($idx -lt 0) { break }
        $count++; $idx += $needle.Length
    }
    return $count
}

function Patch-File([string]$rel, [string]$old, [string]$new, [string]$label) {
    $path = Join-Path $base $rel
    $content = [System.IO.File]::ReadAllText($path)
    $content = $content -replace "`r`n", "`n"
    $oldN = $old -replace "`r`n", "`n"
    $newN = $new -replace "`r`n", "`n"
    $c = Count-Occ $content $oldN
    if ($c -ne 1) { throw "PATCH FAIL [$label] in $rel : expected 1 match, found $c" }
    $content = $content.Replace($oldN, $newN)
    [System.IO.File]::WriteAllText($path, $content, (New-Object System.Text.UTF8Encoding($false)))
    Write-Output "OK $label"
}

# 4b) mcAccountSpinner webview_login_done (Microsoft oauth callback) handlerini kapat
Patch-File "com\kdt\mcgui\mcAccountSpinner.smali" @'
.method synthetic lambda$new$3$com-kdt-mcgui-mcAccountSpinner(Ljava/lang/String;Landroid/net/Uri;)Z
    .locals 3

    .line 128
'@ @'
.method synthetic lambda$new$3$com-kdt-mcgui-mcAccountSpinner(Ljava/lang/String;Landroid/net/Uri;)Z
    .locals 3

    const/4 v0, 0x0

    return v0

    .line 128
'@ "4b-ms-callback-off"

# 5) LauncherActivity surum kurulum kapisi: yerel hesaba izin ver
Patch-File "net\kdt\pojavlaunch\LauncherActivity.smali" @"
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isLocal()Z

    move-result p1

    if-nez p1, :cond_6
"@ @"
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isLocal()Z

    move-result p1

    if-nez p1, :cond_7
"@ "5-launcher-download-gate"

# 6) MinecraftDownloader: yerel profil + online ise gercek indirme yap
Patch-File "net\kdt\pojavlaunch\tasks\MinecraftDownloader.smali" @"
    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isLocalProfile:Z

    if-nez v3, :cond_1

    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isOnline:Z
"@ @"
    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isLocalProfile:Z

    if-nez v3, :cond_0

    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isOnline:Z
"@ "6-downloader-local-download"

Write-Output "ALL PATCHES DONE"
