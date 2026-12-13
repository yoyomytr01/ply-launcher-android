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

# 1) Tools.hasOnlineProfile() -> her zaman true (premium kapilarini kaldirir, local hesap da gecer)
Patch-File "net\kdt\pojavlaunch\Tools.smali" @"
.method public static hasOnlineProfile()Z
    .locals 3

    .line 1834
    invoke-static {}, Lnet/kdt/pojavlaunch/PojavProfile;->getAllProfiles()Ljava/util/List;
"@ @"
.method public static hasOnlineProfile()Z
    .locals 3

    const/4 v0, 0x1

    return v0

    .line 1834
    invoke-static {}, Lnet/kdt/pojavlaunch/PojavProfile;->getAllProfiles()Ljava/util/List;
"@ "1-hasOnlineProfile"

# 2) LocalLoginFragment: hesap dosyasini dogrudan kaydet (ExtraCore yarisi bypass)
Patch-File "net\kdt\pojavlaunch\fragments\LocalLoginFragment.smali" @"
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, ""
"@ @"
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;-><init>()V

    iput-object p1, v1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    :try_start_ply
    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->save()Ljava/lang/String;
    :try_end_ply
    .catch Ljava/io/IOException; {:try_start_ply .. :try_end_ply} :ply_save_ex

    goto :ply_save_done

    :ply_save_ex
    move-exception v1

    :ply_save_done
    const-string v0, ""
"@ "2-local-direct-save"

# 3a) SelectAuthFragment: Microsoft butonu tiklamasi artik Yerel Giris ekranini acar
Patch-File "net\kdt\pojavlaunch\fragments\SelectAuthFragment.smali" @"
    const-class v0, Lnet/kdt/pojavlaunch/fragments/MicrosoftLoginFragment;

    const-string v1, "MICROSOFT_LOGIN_FRAGMENT"
"@ @"
    const-class v0, Lnet/kdt/pojavlaunch/fragments/LocalLoginFragment;

    const-string v1, "LOCAL_LOGIN_FRAGMENT"
"@ "3a-ms-button-redirect"

# 3b) SelectAuthFragment: Microsoft butonunu gizle
Patch-File "net\kdt\pojavlaunch\fragments\SelectAuthFragment.smali" @"
    check-cast p2, Landroid/widget/Button;

    const v0, 0x7f0a006a
"@ @"
    check-cast p2, Landroid/widget/Button;

    const/16 v0, 0x8

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setVisibility(I)V

    const v0, 0x7f0a006a
"@ "3b-ms-button-hide"

# 4a) mcAccountSpinner.performLogin: Microsoft token yenilemeyi kapat
Patch-File "com\kdt\mcgui\mcAccountSpinner.smali" @"
    iget-boolean v0, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isMicrosoft:Z

    if-eqz v0, :cond_2
"@ @"
    iget-boolean v0, p1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isMicrosoft:Z

    goto :cond_2
"@ "4a-ms-refresh-off"

# 4b) mcAccountSpinner webview_login_done (Microsoft oauth callback) handlerini kapat
Patch-File "com\kdt\mcgui\mcAccountSpinner.smali" @"
.method synthetic lambda\$new\$3\$com-kdt-mcgui-mcAccountSpinner(Ljava/lang/String;Landroid/net/Uri;)Z
    .locals 3

    .line 128
"@ @"
.method synthetic lambda\$new\$3\$com-kdt-mcgui-mcAccountSpinner(Ljava/lang/String;Landroid/net/Uri;)Z
    .locals 3

    const/4 v0, 0x0

    return v0

    .line 128
"@ "4b-ms-callback-off"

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
