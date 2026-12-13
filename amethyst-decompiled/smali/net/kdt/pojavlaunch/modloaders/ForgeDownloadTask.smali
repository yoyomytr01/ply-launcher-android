.class public Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;
.super Ljava/lang/Object;
.source "ForgeDownloadTask.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;


# instance fields
.field private mDownloadUrl:Ljava/lang/String;

.field private mFullVersion:Ljava/lang/String;

.field private mGameVersion:Ljava/lang/String;

.field private final mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

.field private mLoaderVersion:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    .line 23
    invoke-static {p2}, Lnet/kdt/pojavlaunch/modloaders/ForgeUtils;->getInstallerUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mDownloadUrl:Ljava/lang/String;

    .line 24
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mFullVersion:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    .line 29
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mLoaderVersion:Ljava/lang/String;

    .line 30
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mGameVersion:Ljava/lang/String;

    return-void
.end method

.method private downloadForge()V
    .locals 4

    .line 47
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mFullVersion:Ljava/lang/String;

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

    const-string v2, "forge-installer.jar"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v1, 0x2000

    .line 50
    new-array v1, v1, [B

    .line 51
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mDownloadUrl:Ljava/lang/String;

    invoke-static {v2, v0, v1, p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    .line 52
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v1, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadFinished(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 56
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v1, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    goto :goto_0

    .line 54
    :catch_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V

    :goto_0
    return-void
.end method


# virtual methods
.method public determineDownloadUrl()Z
    .locals 5

    .line 61
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mDownloadUrl:Ljava/lang/String;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mFullVersion:Ljava/lang/String;

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const v0, 0x7f1000b4

    const/4 v2, 0x0

    .line 62
    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "install_modpack"

    invoke-static {v4, v2, v0, v3}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 64
    :try_start_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->findVersion()Z

    move-result v0

    if-nez v0, :cond_1

    .line 65
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v2

    :cond_1
    return v1

    :catch_0
    move-exception v0

    .line 69
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v1, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    return v2
.end method

.method public findVersion()Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 76
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/ForgeUtils;->downloadForgeVersions()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 78
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mGameVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mLoaderVersion:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 79
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 80
    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 81
    :cond_1
    iput-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mFullVersion:Ljava/lang/String;

    .line 82
    invoke-static {v3}, Lnet/kdt/pojavlaunch/modloaders/ForgeUtils;->getInstallerUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mDownloadUrl:Ljava/lang/String;

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1
.end method

.method public run()V
    .locals 1

    .line 34
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->determineDownloadUrl()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 35
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->downloadForge()V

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
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;->mFullVersion:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "install_modpack"

    const v1, 0x7f1000b3

    invoke-static {p2, p1, v1, v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method
