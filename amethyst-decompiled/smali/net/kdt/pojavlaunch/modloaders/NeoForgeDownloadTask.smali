.class public Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;
.super Ljava/lang/Object;
.source "NeoForgeDownloadTask.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;


# static fields
.field private static final NEOFORGE_INSTALLER_URL:Ljava/lang/String; = "https://maven.neoforged.net/releases/net/neoforged/neoforge/%1$s/neoforge-%1$s-installer.jar"


# instance fields
.field private final mDownloadUrl:Ljava/lang/String;

.field private final mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

.field private final mLoaderVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Ljava/lang/String;)V
    .locals 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    const/4 p1, 0x1

    .line 26
    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p2, p1, v0

    const-string v0, "https://maven.neoforged.net/releases/net/neoforged/neoforge/%1$s/neoforge-%1$s-installer.jar"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mDownloadUrl:Ljava/lang/String;

    .line 27
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mLoaderVersion:Ljava/lang/String;

    return-void
.end method

.method private downloadNeoForge()V
    .locals 4

    .line 47
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mLoaderVersion:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "install_modpack"

    const v3, 0x7f1000b3

    invoke-static {v0, v2, v3, v1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 49
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    const-string v2, "neoforge-installer.jar"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v1, 0x2000

    .line 50
    new-array v1, v1, [B

    .line 51
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mDownloadUrl:Ljava/lang/String;

    invoke-static {v2, v0, v1, p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    .line 52
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v1, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadFinished(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 56
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v1, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    goto :goto_0

    .line 54
    :catch_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V

    :goto_0
    return-void
.end method


# virtual methods
.method public determineDownloadUrl()Z
    .locals 4

    const v0, 0x7f100165

    const/4 v1, 0x0

    .line 61
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "install_modpack"

    invoke-static {v3, v1, v0, v2}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 63
    :try_start_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->findVersion()Z

    move-result v0

    if-nez v0, :cond_0

    .line 64
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :cond_0
    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v0

    .line 68
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v2, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    return v1
.end method

.method public findVersion()Z
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 75
    invoke-static {}, Lnet/kdt/pojavlaunch/fragments/NeoForgeInstallFragment;->downloadNeoForgeVersions()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 77
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 78
    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mLoaderVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    return v1
.end method

.method public run()V
    .locals 1

    .line 34
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->determineDownloadUrl()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 35
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->downloadNeoForge()V

    .line 37
    :cond_0
    const-string v0, "install_modpack"

    invoke-static {v0}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    return-void
.end method

.method public updateProgress(II)V
    .locals 2

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 43
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/NeoForgeDownloadTask;->mLoaderVersion:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "install_modpack"

    const v1, 0x7f1000b3

    invoke-static {p2, p1, v1, v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method
