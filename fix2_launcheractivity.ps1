$ErrorActionPreference = 'Stop'
$path = "D:\PlyLauncher-Android\build\amethyst-decompiled\smali\net\kdt\pojavlaunch\LauncherActivity.smali"
$lines = [System.IO.File]::ReadAllLines($path)
$start = -1
$end = -1
for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i].Contains('.method private autoImportModpackIfFirstLaunch()V')) { $start = $i; break }
}
if ($start -lt 0) { throw "method start not found" }
for ($j = $start + 1; $j -lt $lines.Count; $j++) {
    if ($lines[$j].Trim() -eq '.end method') { $end = $j; break }
}
if ($end -lt 0) { throw "method end not found" }
$newMethod = @'
.method private autoImportModpackIfFirstLaunch()V
    .locals 6

    const-string v0, "ply_prefs"

    const/4 v5, 0x0

    invoke-virtual {p0, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ply_modpack_imported"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_skip

    new-instance v2, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;

    invoke-direct {v2, p0}, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;-><init>(Landroid/content/Context;)V

    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_skip
    return-void
.end method
'@
$newLines = $newMethod -split "`r?`n"
$out = @()
if ($start -gt 0) { $out += $lines[0..($start-1)] }
$out += $newLines
if ($end + 1 -lt $lines.Count) { $out += $lines[($end+1)..($lines.Count-1)] }
$enc = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllLines($path, $out, $enc)
Write-Host "OK start=$start end=$end oldCount=$($end-$start+1) newCount=$($newLines.Count) total=$($out.Count)"
