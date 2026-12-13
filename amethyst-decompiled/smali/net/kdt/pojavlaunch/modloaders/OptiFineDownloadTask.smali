.class public Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;
.super Ljava/lang/Object;
.source "OptiFineDownloadTask.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;
.implements Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;


# static fields
.field private static final sMcVersionPattern:Ljava/util/regex/Pattern;


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final mDestinationFile:Ljava/io/File;

.field private mDownloaderThrowable:Ljava/lang/Throwable;

.field private final mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

.field private final mMinecraftDownloadLock:Ljava/lang/Object;

.field private final mOptiFineVersion:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    const-string v0, "([0-9]+)\\.([0-9]+)\\.?([0-9]+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->sMcVersionPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Landroid/app/Activity;)V
    .locals 2

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mMinecraftDownloadLock:Ljava/lang/Object;

    .line 30
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mOptiFineVersion:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;

    .line 31
    new-instance p1, Ljava/io/File;

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    const-string v1, "optifine-installer.jar"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mDestinationFile:Ljava/io/File;

    .line 32
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    .line 33
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->activity:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public determineMinecraftVersion()Ljava/lang/String;
    .locals 4

    .line 72
    sget-object v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->sMcVersionPattern:Ljava/util/regex/Pattern;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mOptiFineVersion:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;->minecraftVersion:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 74
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    .line 75
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2e

    .line 76
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    .line 77
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    .line 78
    invoke-virtual {v0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 79
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    const-string v3, "0"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 80
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 85
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V

    const/4 v0, 0x0

    return-object v0
.end method

.method public downloadMinecraft(Ljava/lang/String;)Z
    .locals 5

    .line 92
    invoke-static {p1}, Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader;->getListedVersion(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 95
    :cond_0
    :try_start_0
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mMinecraftDownloadLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 96
    :try_start_1
    new-instance v3, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-direct {v3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;-><init>()V

    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->activity:Landroid/app/Activity;

    invoke-virtual {v3, v4, v0, p1, p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->start(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;)V

    .line 97
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mMinecraftDownloadLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->wait()V

    .line 98
    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    .line 100
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 102
    :goto_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mDownloaderThrowable:Ljava/lang/Throwable;

    if-nez p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public onDownloadDone()V
    .locals 2

    .line 113
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mMinecraftDownloadLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 114
    :try_start_0
    iput-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mDownloaderThrowable:Ljava/lang/Throwable;

    .line 115
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mMinecraftDownloadLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 116
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onDownloadFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 121
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mMinecraftDownloadLock:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mDownloaderThrowable:Ljava/lang/Throwable;

    .line 123
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mMinecraftDownloadLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 124
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public run()V
    .locals 4

    .line 38
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mOptiFineVersion:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;->versionName:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "install_modpack"

    const v3, 0x7f10017e

    invoke-static {v0, v2, v3, v1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 40
    :try_start_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->runCatching()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mDestinationFile:Ljava/io/File;

    invoke-interface {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadFinished(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 42
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v2, v1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    .line 44
    :cond_0
    :goto_0
    invoke-static {v0}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    return-void
.end method

.method public runCatching()Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->scrapeDownloadsPage()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 50
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->determineMinecraftVersion()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    return v1

    .line 52
    :cond_1
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->downloadMinecraft(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 53
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mDownloaderThrowable:Ljava/lang/Throwable;

    instance-of v2, v0, Ljava/lang/Exception;

    if-eqz v2, :cond_2

    .line 54
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    check-cast v0, Ljava/lang/Exception;

    invoke-interface {v2, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    goto :goto_0

    .line 56
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mDownloaderThrowable:Ljava/lang/Throwable;

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 57
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v2, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    :goto_0
    return v1

    .line 61
    :cond_3
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mDestinationFile:Ljava/io/File;

    const/16 v2, 0x2000

    new-array v2, v2, [B

    invoke-static {v0, v1, v2, p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    const/4 v0, 0x1

    return v0
.end method

.method public scrapeDownloadsPage()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mOptiFineVersion:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;->downloadUrl:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/OFDownloadPageScraper;->run(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 67
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    invoke-interface {v1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V

    :cond_0
    return-object v0
.end method

.method public updateProgress(II)V
    .locals 2

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 108
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;->mOptiFineVersion:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;

    iget-object p2, p2, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;->versionName:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const-string p2, "install_modpack"

    const v1, 0x7f10017e

    invoke-static {p2, p1, v1, v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method
