.class public Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;

# instance fields
.field private final ctx:Landroid/content/Context;

# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;->ctx:Landroid/content/Context;

    return-void
.end method

# virtual methods
.method public run()V
    .locals 6

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;->ctx:Landroid/content/Context;

    const-string v1, "ply_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "ply_modpack_imported"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_done

    :try_start_0
    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    if-eqz v5, :cond_cache

    goto :goto_cache_ok

    :cond_cache
    iget-object v5, p0, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;->ctx:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v5

    :goto_cache_ok
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "create-fly-high.mrpack"

    const-string v3, "create-fly-high.mrpack"

    const/4 v4, 0x1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;->ctx:Landroid/content/Context;

    invoke-static {v0, v2, v1, v3, v4}, Lnet/kdt/pojavlaunch/Tools;->copyAssetFile(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    new-instance v3, Ljava/io/File;

    const-string v2, "create-fly-high.mrpack"

    invoke-direct {v3, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const v4, 0x7f100075

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;->ctx:Landroid/content/Context;

    invoke-virtual {v0, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    invoke-direct {v1, v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;->importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    if-eqz v1, :try_end_0

    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;->ctx:Landroid/content/Context;

    invoke-direct {v2, v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;-><init>(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;)V

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getDownloadTask(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)Ljava/lang/Runnable;

    move-result-object v1

    if-eqz v1, :try_end_0

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    iget-object v0, p0, Lnet/kdt/pojavlaunch/LauncherActivity$PlyAutoImport;->ctx:Landroid/content/Context;

    const-string v1, "ply_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ply_modpack_imported"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :cond_done

    :catch_0
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_done
    return-void
.end method
