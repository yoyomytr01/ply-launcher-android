.class public Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;
.super Ljava/lang/Object;
.source "MinecraftDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;
    }
.end annotation


# static fields
.field private static final MAVEN_CENTRAL_REPO1:Ljava/lang/String; = "https://repo1.maven.org/maven2/"

.field public static final MINECRAFT_RES:Ljava/lang/String; = "https://resources.download.minecraft.net/"

.field private static final ONE_MEGABYTE:D = 1048576.0

.field private static final sThreadLocalDownloadBuffer:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[B>;"
        }
    .end annotation
.end field


# instance fields
.field private isLocalProfile:Z

.field private isOnline:Z

.field private mDeclaredNatives:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private mDownloaderThreadException:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Ljava/lang/Exception;",
            ">;"
        }
    .end annotation
.end field

.field private mInternetUsageCounter:Ljava/util/concurrent/atomic/AtomicLong;

.field private mProcessedFileCounter:Ljava/util/concurrent/atomic/AtomicLong;

.field private mProcessedSizeCounter:Ljava/util/concurrent/atomic/AtomicLong;

.field private mScheduledDownloadTasks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;",
            ">;"
        }
    .end annotation
.end field

.field private mSourceJarFile:Ljava/io/File;

.field private mTargetJarFile:Ljava/io/File;

.field private mTotalFileCount:J

.field private mTotalSize:J

.field private mUseFileCounter:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 62
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->sThreadLocalDownloadBuffer:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 64
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isLocalProfile:Z

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isOnline:Z

    return p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 46
    iget-object p0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mInternetUsageCounter:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicReference;
    .locals 0

    .line 46
    iget-object p0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDownloaderThreadException:Ljava/util/concurrent/atomic/AtomicReference;

    return-object p0
.end method

.method static synthetic access$300(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 46
    iget-object p0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mProcessedFileCounter:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$400(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 46
    iget-object p0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mProcessedSizeCounter:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method static synthetic access$500()[B
    .locals 1

    .line 46
    invoke-static {}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->getLocalBuffer()[B

    move-result-object v0

    return-object v0
.end method

.method private createGameJarPath(Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .line 199
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".jar"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private createGameJsonPath(Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .line 195
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private downloadAndProcessMetadata(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 285
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->downloadGameJson(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Ljava/io/File;

    move-result-object p2

    goto :goto_0

    .line 286
    :cond_0
    invoke-direct {p0, p3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->createGameJsonPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 287
    :goto_0
    invoke-virtual {p2}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 288
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object p2

    const-class v1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-virtual {v0, p2, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    if-eqz p1, :cond_2

    .line 293
    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/NewJREUtil;->installNewJreIfNeeded(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 294
    :cond_1
    new-instance p2, Ljava/lang/RuntimeException;

    const p3, 0x7f1000a3

    invoke-virtual {p1, p3}, Landroid/app/Activity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 297
    :cond_2
    :goto_1
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->downloadAssetsIndex(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Lnet/kdt/pojavlaunch/JAssets;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 298
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleAssetDownloads(Lnet/kdt/pojavlaunch/JAssets;)V

    .line 301
    :cond_3
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->getClientInfo(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 302
    invoke-direct {p0, v0, p3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleGameJarDownload(Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;Ljava/lang/String;)V

    .line 304
    :cond_4
    iget-object p3, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    if-eqz p3, :cond_5

    iget-object p3, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->libraries:[Lnet/kdt/pojavlaunch/value/DependentLibrary;

    invoke-direct {p0, p3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleLibraryDownloads([Lnet/kdt/pojavlaunch/value/DependentLibrary;)V

    .line 306
    :cond_5
    iget-object p3, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->logging:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;

    if-eqz p3, :cond_6

    iget-object p3, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->logging:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;

    invoke-direct {p0, p3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleLoggingAssetDownloadIfNeeded(Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;)V

    .line 308
    :cond_6
    iget-object p3, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-static {p3}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_7

    .line 309
    iget-object p3, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-static {p3}, Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader;->getListedVersion(Ljava/lang/String;)Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    move-result-object p3

    .line 311
    iget-object p2, p2, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-direct {p0, p1, p3, p2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->downloadAndProcessMetadata(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_7
    const/4 p1, 0x1

    return p1

    .line 290
    :cond_8
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unable to read Version JSON for version "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private downloadAssetsIndex(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Lnet/kdt/pojavlaunch/JAssets;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assetIndex:Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;

    if-eqz v0, :cond_1

    .line 256
    iget-object v1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assets:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    new-instance v1, Ljava/io/File;

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->ASSETS_PATH:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "indexes"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v4, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->assets:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".json"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 258
    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 259
    iget-object p1, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;->sha1:Ljava/lang/String;

    new-instance v2, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda1;-><init>(Ljava/io/File;Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;)V

    invoke-static {v1, p1, v2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->ensureSha1(Ljava/io/File;Ljava/lang/String;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 265
    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    const-class v1, Lnet/kdt/pojavlaunch/JAssets;

    invoke-virtual {p1, v0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/JAssets;

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private downloadGame(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const v0, 0x7f10016d

    const/4 v1, 0x0

    .line 132
    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "download_minecraft"

    invoke-static {v3, v1, v0, v2}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 133
    new-instance v0, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;-><init>()V

    .line 135
    invoke-direct {p0, p3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->createGameJarPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    iput-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTargetJarFile:Ljava/io/File;

    .line 136
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mScheduledDownloadTasks:Ljava/util/ArrayList;

    .line 137
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDeclaredNatives:Ljava/util/ArrayList;

    .line 138
    new-instance v2, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v3, 0x0

    invoke-direct {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mProcessedFileCounter:Ljava/util/concurrent/atomic/AtomicLong;

    .line 139
    new-instance v2, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mProcessedSizeCounter:Ljava/util/concurrent/atomic/AtomicLong;

    .line 140
    new-instance v2, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mInternetUsageCounter:Ljava/util/concurrent/atomic/AtomicLong;

    .line 141
    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDownloaderThreadException:Ljava/util/concurrent/atomic/AtomicReference;

    .line 142
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mUseFileCounter:Z

    .line 144
    invoke-direct {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->downloadAndProcessMetadata(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;)Z

    .line 146
    new-instance v10, Ljava/util/concurrent/ArrayBlockingQueue;

    iget-object p1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mScheduledDownloadTasks:Ljava/util/ArrayList;

    .line 147
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    invoke-direct {v10, p1, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(IZ)V

    .line 148
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v7, 0x1f4

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const/4 v5, 0x4

    const/4 v6, 0x4

    move-object v4, p1

    invoke-direct/range {v4 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    .line 153
    iget-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mScheduledDownloadTasks:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;

    invoke-virtual {p1, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 154
    :cond_0
    invoke-virtual {p1}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    .line 157
    :goto_1
    :try_start_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDownloaderThreadException:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p2

    if-nez p2, :cond_2

    sget-object p2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x21

    .line 158
    invoke-virtual {p1, v1, v2, p2}, Ljava/util/concurrent/ThreadPoolExecutor;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 159
    iget-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mInternetUsageCounter:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/tasks/SpeedCalculator;->feed(J)D

    move-result-wide v1

    const-wide/high16 v3, 0x4130000000000000L    # 1048576.0

    div-double/2addr v1, v3

    .line 160
    iget-boolean p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mUseFileCounter:Z

    if-eqz p2, :cond_1

    invoke-direct {p0, v1, v2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->reportProgressFileCounter(D)V

    goto :goto_1

    .line 161
    :cond_1
    invoke-direct {p0, v1, v2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->reportProgressSizeCounter(D)V

    goto :goto_1

    .line 163
    :cond_2
    iget-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDownloaderThreadException:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Exception;

    if-nez p2, :cond_3

    .line 167
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->ensureJarFileCopy()V

    .line 168
    invoke-direct {p0, p3}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->extractNatives(Ljava/lang/String;)V

    goto :goto_2

    .line 165
    :cond_3
    throw p2
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    :catch_0
    invoke-virtual {p1}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    :goto_2
    return-void
.end method

.method private downloadGameJson(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Ljava/io/File;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException;
        }
    .end annotation

    .line 236
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->createGameJsonPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 237
    iget-object v1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->sha1:Ljava/lang/String;

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 239
    :cond_0
    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 241
    :try_start_0
    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VERIFY_MANIFEST:Z

    if-eqz v1, :cond_1

    iget-object v1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->sha1:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    new-instance v2, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0, p1}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda2;-><init>(Ljava/io/File;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->ensureSha1(Ljava/io/File;Ljava/lang/String;Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    :try_end_0
    .catch Lnet/kdt/pojavlaunch/utils/DownloadUtils$SHA1VerificationException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    .line 248
    invoke-static {}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->isMirrored()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance p1, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/mirrors/MirrorTamperedException;-><init>()V

    throw p1

    .line 249
    :cond_2
    throw p1
.end method

.method private ensureJarFileCopy()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 208
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mSourceJarFile:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 209
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTargetJarFile:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 210
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTargetJarFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 211
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTargetJarFile:Ljava/io/File;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 212
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Copying "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mSourceJarFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTargetJarFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NewMCDownloader"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mSourceJarFile:Ljava/io/File;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTargetJarFile:Ljava/io/File;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lorg/apache/commons/io/FileUtils;->copyFile(Ljava/io/File;Ljava/io/File;Z)V

    return-void
.end method

.method private extractNatives(Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 217
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDeclaredNatives:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 218
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDeclaredNatives:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    .line 221
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v5, v4, [Ljava/lang/Object;

    aput-object v2, v5, v1

    const/4 v2, 0x1

    aput-object v3, v5, v2

    .line 220
    const-string v3, "download_minecraft"

    const v6, 0x7f10016c

    invoke-static {v3, v1, v6, v5}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 223
    new-instance v5, Ljava/io/File;

    sget-object v7, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "natives/"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v5, v7, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 224
    invoke-static {v5}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureDirectory(Ljava/io/File;)V

    .line 225
    new-instance p1, Lnet/kdt/pojavlaunch/tasks/NativesExtractor;

    invoke-direct {p1, v5}, Lnet/kdt/pojavlaunch/tasks/NativesExtractor;-><init>(Ljava/io/File;)V

    .line 227
    iget-object v5, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDeclaredNatives:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v7, 0x0

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/io/File;

    .line 228
    invoke-virtual {p1, v8}, Lnet/kdt/pojavlaunch/tasks/NativesExtractor;->extractFromAar(Ljava/io/File;)V

    add-int/2addr v7, v2

    mul-int/lit8 v8, v7, 0x64

    .line 230
    div-int/2addr v8, v0

    .line 231
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-array v11, v4, [Ljava/lang/Object;

    aput-object v9, v11, v1

    aput-object v10, v11, v2

    .line 230
    invoke-static {v3, v8, v6, v11}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getClientInfo(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;
    .locals 1

    .line 269
    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->downloads:Ljava/util/Map;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 271
    :cond_0
    const-string v0, "client"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;

    return-object p1
.end method

.method private static getLocalBuffer()[B
    .locals 2

    .line 456
    sget-object v0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->sThreadLocalDownloadBuffer:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const v1, 0x8000

    .line 458
    new-array v1, v1, [B

    .line 459
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v1
.end method

.method private growDownloadList(I)V
    .locals 2

    .line 317
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mScheduledDownloadTasks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->ensureCapacity(I)V

    return-void
.end method

.method static synthetic lambda$downloadAssetsIndex$2(Ljava/io/File;Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 261
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 260
    const-string v0, "download_minecraft"

    const v4, 0x7f10016b

    invoke-static {v0, v3, v4, v2}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 262
    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;->url:Ljava/lang/String;

    invoke-static {v1, p1, p0}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->downloadFileMirrored(ILjava/lang/String;Ljava/io/File;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$downloadGameJson$1(Ljava/io/File;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 243
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    .line 242
    const-string v0, "download_minecraft"

    const v4, 0x7f10016b

    invoke-static {v0, v3, v4, v2}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 244
    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->url:Ljava/lang/String;

    invoke-static {v1, p1, p0}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->downloadFileMirrored(ILjava/lang/String;Ljava/io/File;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private reportProgressFileCounter(D)V
    .locals 6

    .line 178
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mProcessedFileCounter:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    const-wide/16 v2, 0x64

    mul-long v2, v2, v0

    .line 179
    iget-wide v4, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTotalFileCount:J

    div-long/2addr v2, v4

    long-to-int v3, v2

    .line 181
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTotalFileCount:J

    .line 182
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, p2, v2

    const/4 v0, 0x1

    aput-object v1, p2, v0

    const/4 v0, 0x2

    aput-object p1, p2, v0

    .line 180
    const-string p1, "download_minecraft"

    const v0, 0x7f100168

    invoke-static {p1, v3, v0, p2}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method

.method private reportProgressSizeCounter(D)V
    .locals 10

    .line 186
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mProcessedSizeCounter:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    long-to-double v2, v0

    const-wide/high16 v4, 0x4130000000000000L    # 1048576.0

    div-double/2addr v2, v4

    .line 188
    iget-wide v6, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTotalSize:J

    long-to-double v8, v6

    div-double/2addr v8, v4

    const-wide/16 v4, 0x64

    mul-long v0, v0, v4

    .line 189
    div-long/2addr v0, v6

    long-to-int v1, v0

    .line 191
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, p2, v3

    const/4 v0, 0x1

    aput-object v2, p2, v0

    const/4 v0, 0x2

    aput-object p1, p2, v0

    .line 190
    const-string p1, "download_minecraft"

    const v0, 0x7f100169

    invoke-static {p1, v1, v0, p2}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method

.method private scheduleAssetDownloads(Lnet/kdt/pojavlaunch/JAssets;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 399
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JAssets;->objects:Ljava/util/Map;

    if-nez v0, :cond_0

    return-void

    .line 401
    :cond_0
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 402
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    invoke-direct {p0, v2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->growDownloadList(I)V

    .line 403
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 404
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/kdt/pojavlaunch/JAssetInfo;

    if-nez v3, :cond_1

    goto :goto_0

    .line 407
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v3, Lnet/kdt/pojavlaunch/JAssetInfo;->hash:Ljava/lang/String;

    const/4 v6, 0x0

    const/4 v7, 0x2

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v3, Lnet/kdt/pojavlaunch/JAssetInfo;->hash:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 408
    iget-boolean v5, p1, Lnet/kdt/pojavlaunch/JAssets;->mapToResources:Z

    if-eqz v5, :cond_2

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->OBSOLETE_RESOURCES_PATH:Ljava/lang/String;

    goto :goto_1

    :cond_2
    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->ASSETS_PATH:Ljava/lang/String;

    .line 409
    :goto_1
    iget-boolean v6, p1, Lnet/kdt/pojavlaunch/JAssets;->virtual:Z

    if-nez v6, :cond_4

    iget-boolean v6, p1, Lnet/kdt/pojavlaunch/JAssets;->mapToResources:Z

    if-eqz v6, :cond_3

    goto :goto_2

    .line 412
    :cond_3
    new-instance v2, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "objects"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    .line 410
    :cond_4
    :goto_2
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v6

    .line 414
    :goto_3
    sget-boolean v5, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CHECK_LIBRARY_SHA:Z

    if-eqz v5, :cond_5

    iget-object v5, v3, Lnet/kdt/pojavlaunch/JAssetInfo;->hash:Ljava/lang/String;

    goto :goto_4

    :cond_5
    const/4 v5, 0x0

    :goto_4
    move-object v7, v5

    .line 415
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "https://resources.download.minecraft.net/"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget v3, v3, Lnet/kdt/pojavlaunch/JAssetInfo;->size:I

    int-to-long v8, v3

    const/4 v10, 0x0

    const/4 v5, 0x2

    move-object v3, p0

    move-object v4, v2

    invoke-direct/range {v3 .. v10}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleDownload(Ljava/io/File;ILjava/lang/String;Ljava/lang/String;JZ)V

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private scheduleDownload(Ljava/io/File;ILjava/lang/String;Ljava/lang/String;JZ)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object v9, p0

    .line 322
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 323
    iget-wide v0, v9, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTotalFileCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, v9, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTotalFileCount:J

    const-wide/16 v0, 0x0

    cmp-long v2, p5, v0

    if-gtz v2, :cond_0

    .line 325
    iget-boolean v2, v9, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mUseFileCounter:Z

    if-nez v2, :cond_0

    .line 326
    invoke-static {p2, p3}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->getContentLengthMirrored(ILjava/lang/String;)J

    move-result-wide v2

    goto :goto_0

    :cond_0
    move-wide/from16 v2, p5

    :goto_0
    cmp-long v4, v2, v0

    if-gez v4, :cond_1

    const/4 v2, 0x1

    .line 332
    iput-boolean v2, v9, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mUseFileCounter:Z

    .line 333
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to determine size of "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", switching to file counter"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "MinecraftDownloader"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-wide v6, v0

    goto :goto_1

    .line 335
    :cond_1
    iget-wide v0, v9, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTotalSize:J

    add-long/2addr v0, v2

    iput-wide v0, v9, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mTotalSize:J

    move-wide v6, v2

    .line 337
    :goto_1
    iget-object v10, v9, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mScheduledDownloadTasks:Ljava/util/ArrayList;

    new-instance v11, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;

    move-object v0, v11

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move-object v4, p3

    move-object/from16 v5, p4

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;-><init>(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;Ljava/io/File;ILjava/lang/String;Ljava/lang/String;JZ)V

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private scheduleGameJarDownload(Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 440
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->createGameJarPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    .line 441
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CHECK_LIBRARY_SHA:Z

    if-eqz v0, :cond_0

    .line 442
    iget-object v0, p1, Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;->sha1:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v4, v0

    const/4 v0, 0x1

    .line 443
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->growDownloadList(I)V

    .line 444
    iget-object v3, p1, Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;->url:Ljava/lang/String;

    iget p1, p1, Lnet/kdt/pojavlaunch/value/MinecraftClientInfo;->size:I

    int-to-long v5, p1

    const/4 v7, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v7}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleDownload(Ljava/io/File;ILjava/lang/String;Ljava/lang/String;JZ)V

    .line 452
    iput-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mSourceJarFile:Ljava/io/File;

    return-void
.end method

.method private scheduleLibraryDownloads([Lnet/kdt/pojavlaunch/value/DependentLibrary;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 358
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->preProcessLibraries([Lnet/kdt/pojavlaunch/value/DependentLibrary;)V

    .line 359
    array-length v0, p1

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->growDownloadList(I)V

    .line 360
    array-length v8, p1

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v10, v8, :cond_7

    aget-object v0, p1, v10

    .line 362
    iget-object v1, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v2, "org.lwjgl"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    .line 364
    :cond_0
    iget-object v1, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    const-string v2, "net.java.dev.jna:jna:"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 365
    const-string v1, "https://repo1.maven.org/maven2/"

    invoke-direct {p0, v1, v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleNativeLibraryDownload(Ljava/lang/String;Lnet/kdt/pojavlaunch/value/DependentLibrary;)V

    .line 367
    :cond_1
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->artifactToPath(Lnet/kdt/pojavlaunch/value/DependentLibrary;)Ljava/lang/String;

    move-result-object v1

    .line 371
    iget-object v2, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    .line 372
    iget-object v2, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    if-eqz v2, :cond_2

    .line 373
    iget-object v2, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->downloads:Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;

    iget-object v2, v2, Lnet/kdt/pojavlaunch/value/DependentLibrary$LibraryDownloads;->artifact:Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;

    .line 374
    iget-object v4, v2, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->sha1:Ljava/lang/String;

    .line 375
    iget-object v5, v2, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->url:Ljava/lang/String;

    .line 376
    iget v2, v2, Lnet/kdt/pojavlaunch/value/MinecraftLibraryArtifact;->size:I

    int-to-long v6, v2

    goto :goto_1

    .line 380
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Skipped library "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->name:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " due to lack of artifact"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NewMCDownloader"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    :cond_3
    const-wide/16 v4, 0x0

    move-wide v6, v4

    move-object v4, v3

    move-object v5, v4

    :goto_1
    if-nez v5, :cond_5

    .line 385
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->url:Ljava/lang/String;

    if-nez v5, :cond_4

    .line 386
    const-string v0, "https://libraries.minecraft.net/"

    goto :goto_2

    .line 387
    :cond_4
    iget-object v0, v0, Lnet/kdt/pojavlaunch/value/DependentLibrary;->url:Ljava/lang/String;

    const-string v5, "http://"

    const-string v11, "https://"

    invoke-virtual {v0, v5, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    move-object v5, v0

    const/4 v11, 0x1

    goto :goto_3

    :cond_5
    const/4 v11, 0x0

    .line 390
    :goto_3
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CHECK_LIBRARY_SHA:Z

    if-nez v0, :cond_6

    move-object v4, v3

    .line 391
    :cond_6
    new-instance v2, Ljava/io/File;

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, v2

    move v2, v3

    move-object v3, v5

    move-wide v5, v6

    move v7, v11

    invoke-direct/range {v0 .. v7}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleDownload(Ljava/io/File;ILjava/lang/String;Ljava/lang/String;JZ)V

    :goto_4
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_0

    :cond_7
    return-void
.end method

.method private scheduleLoggingAssetDownloadIfNeeded(Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 425
    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;->client:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;->client:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;->file:Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;

    if-nez v0, :cond_0

    goto :goto_0

    .line 426
    :cond_0
    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;->client:Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig$LoggingClientConfig;->file:Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;

    .line 427
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "security"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;->id:Ljava/lang/String;

    const-string v3, "client"

    const-string v4, "log4j-rce-patch"

    .line 428
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 430
    :cond_1
    new-instance v2, Ljava/io/File;

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    iget-object v1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;->id:Ljava/lang/String;

    invoke-direct {v2, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    iget-object v4, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;->url:Ljava/lang/String;

    iget-object v5, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;->sha1:Ljava/lang/String;

    iget-wide v6, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;->size:J

    const/4 v8, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v8}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleDownload(Ljava/io/File;ILjava/lang/String;Ljava/lang/String;JZ)V

    :cond_2
    :goto_0
    return-void
.end method

.method private scheduleNativeLibraryDownload(Ljava/lang/String;Lnet/kdt/pojavlaunch/value/DependentLibrary;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 350
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->artifactToPath(Lnet/kdt/pojavlaunch/value/DependentLibrary;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/utils/FileUtils;->removeExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".aar"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 352
    new-instance v2, Ljava/io/File;

    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_LIBRARY:Ljava/lang/String;

    invoke-direct {v2, p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    iget-object p1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->mDeclaredNatives:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide/16 v6, 0x0

    const/4 v8, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .line 354
    invoke-direct/range {v1 .. v8}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->scheduleDownload(Ljava/io/File;ILjava/lang/String;Ljava/lang/String;JZ)V

    return-void
.end method


# virtual methods
.method synthetic lambda$start$0$net-kdt-pojavlaunch-tasks-MinecraftDownloader(Ljava/lang/String;Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V
    .locals 6

    .line 89
    const-string v0, ".json"

    const-string v1, "/"

    .line 0
    const-string v2, "Minecraft "

    .line 89
    :try_start_0
    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isLocalProfile:Z

    if-nez v3, :cond_0

    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isOnline:Z

    if-nez v3, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    invoke-direct {p0, p3, p4, p1}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->downloadGame(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;)V

    .line 113
    invoke-interface {p2}, Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;->onDownloadDone()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    goto/16 :goto_4

    .line 95
    :cond_1
    :goto_0
    :try_start_1
    new-instance p3, Ljava/io/File;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p3, p4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 96
    sget-object p4, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-class v4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    invoke-virtual {p4, v3, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    .line 99
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->DIR_HOME_VERSION:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 100
    iget-object v0, p4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object p4, p4, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->inheritsFrom:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :cond_2
    move-object p4, p1

    .line 103
    :goto_1
    :try_start_2
    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v4, 0x0

    cmp-long p3, v0, v4

    if-eqz p3, :cond_4

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long p3, v0, v4

    if-eqz p3, :cond_4

    .line 106
    :cond_3
    invoke-interface {p2}, Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;->onDownloadDone()V

    goto :goto_4

    .line 104
    :cond_4
    new-instance p3, Ljava/lang/RuntimeException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is needed by "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p3

    move-object p1, p4

    goto :goto_2

    :catch_1
    move-exception p3

    .line 108
    :goto_2
    :try_start_3
    iget-boolean p4, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isOnline:Z

    if-nez p4, :cond_5

    const-string p4, "Please ensure you have an internet connection"

    goto :goto_3

    :cond_5
    const-string p4, "Please try again on your Microsoft Account"

    .line 109
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not currently installed. "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p3}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    goto :goto_4

    :catch_2
    move-exception p1

    .line 116
    invoke-interface {p2, p1}, Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;->onDownloadFailed(Ljava/lang/Throwable;)V

    .line 118
    :goto_4
    const-string p1, "download_minecraft"

    invoke-static {p1}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    return-void
.end method

.method public start(Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;Ljava/lang/String;Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;)V
    .locals 8

    if-eqz p1, :cond_0

    .line 78
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->isLocalProfile(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isLocalProfile:Z

    .line 79
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->isOnline(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isOnline:Z

    .line 80
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->isDemoProfile(Landroid/content/Context;)Z

    move-result v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->switchDemo(Z)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 83
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->isLocalProfile:Z

    .line 84
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->switchDemo(Z)V

    .line 87
    :goto_0
    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;

    move-object v1, v7

    move-object v2, p0

    move-object v3, p3

    move-object v4, p4

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;Ljava/lang/String;Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;Landroid/app/Activity;Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)V

    invoke-interface {v0, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
