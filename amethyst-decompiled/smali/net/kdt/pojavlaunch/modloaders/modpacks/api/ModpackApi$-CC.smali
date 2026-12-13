.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$-CC;
.super Ljava/lang/Object;
.source "ModpackApi.java"


# direct methods
.method public static $default$handleInstallation(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V
    .locals 4
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    .line 0
    const v0, 0x7f1000cd

    const/4 v1, 0x0

    .line 59
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "install_modpack"

    invoke-static {v3, v1, v0, v2}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 60
    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p3, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;ILandroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static $default$searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
    .locals 1
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    .line 0
    const/4 v0, 0x0

    .line 41
    invoke-interface {p0, p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic $private$lambda$handleInstallation$0(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;ILandroid/content/Context;)V
    .locals 0
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    .line 62
    :try_start_0
    invoke-interface {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->installMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 64
    :cond_0
    new-instance p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;

    invoke-direct {p2, p3, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;-><init>(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;)V

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getDownloadTask(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)Ljava/lang/Runnable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const p2, 0x7f100151

    .line 66
    invoke-static {p3, p2, p1}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Landroid/content/Context;ILjava/lang/Throwable;)V

    :goto_0
    return-void
.end method
