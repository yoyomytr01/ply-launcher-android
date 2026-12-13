$ErrorActionPreference = 'Stop'
$path = 'D:\PlyLauncher-Android\build\amethyst-decompiled\smali\net\kdt\pojavlaunch\LauncherActivity.smali'
$raw = [System.IO.File]::ReadAllText($path)
$nl = if ($raw.Contains("`r`n")) { "`r`n" } else { "`n" }
$lines = [System.Collections.Generic.List[string]]::new()
foreach($l in ($raw -split "`r?`n")){ [void]$lines.Add($l) }

# 1) private method cagrisi invoke-direct olmali
$doneA = $false
for($i=0;$i -lt $lines.Count;$i++){
  if($lines[$i].Trim() -eq 'invoke-virtual {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->autoImportModpackIfFirstLaunch()V'){
    $lines[$i] = '    invoke-direct {p0}, Lnet/kdt/pojavlaunch/LauncherActivity;->autoImportModpackIfFirstLaunch()V'
    $doneA = $true
    break
  }
}

# 2) metodu tamamen duzeltilmis haliyle degistir
$start = -1
for($i=0;$i -lt $lines.Count;$i++){
  if($lines[$i].Trim() -eq '.method private autoImportModpackIfFirstLaunch()V'){ $start = $i; break }
}
if($start -lt 0){ throw 'method start not found' }
$end = -1
for($i=$start+1;$i -lt $lines.Count;$i++){
  if($lines[$i].Trim() -eq '.end method'){ $end = $i; break }
}
if($end -lt 0){ throw 'method end not found' }

$newMethodText = @'
.method private autoImportModpackIfFirstLaunch()V
    .locals 6
    .line 0
    const-string v0, "ply_prefs"

    const/4 v5, 0x0

    invoke-virtual {p0, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ply_modpack_imported"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_skip

    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "create-fly-high.mrpack"

    const-string v3, "create-fly-high.mrpack"

    const/4 v4, 0x1

    invoke-static {p0, v2, v1, v3, v4}, Lnet/kdt/pojavlaunch/Tools;->copyAssetFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    const-string v2, "create-fly-high.mrpack"

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const v4, 0x7f100075

    invoke-virtual {p0, v4}, Lnet/kdt/pojavlaunch/LauncherActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    invoke-direct {v1, v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    if-eqz v1, :try_end_0

    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;

    invoke-direct {v2, p0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;-><init>(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;)V

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getDownloadTask(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    const-string v2, "ply_prefs"

    const/4 v5, 0x0

    invoke-virtual {p0, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "ply_modpack_imported"

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :try_end_0

    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_end

    :catch_0
    move-exception v1

    :goto_end
    :cond_skip
    return-void
.end method
'@
$newMethodLines = $newMethodText -split "`r?`n"

$before = $lines.GetRange(0, $start)
$after = $lines.GetRange($end + 1, $lines.Count - ($end + 1))

$out = [System.Collections.Generic.List[string]]::new()
$out.AddRange([string[]]$before)
$out.AddRange([string[]]$newMethodLines)
$out.AddRange([string[]]$after)

[System.IO.File]::WriteAllText($path, ([string]::Join($nl, $out)), (New-Object System.Text.UTF8Encoding($false)))
Write-Output "OK doneA=$doneA start=$start end=$end newCount=$($newMethodLines.Count)"
