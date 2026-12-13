.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;
.super Ljava/lang/Object;
.source "ModDownloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;
    }
.end annotation


# static fields
.field private static final sThreadLocalBuffer:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[B>;"
        }
    .end annotation
.end field


# instance fields
.field private final mDestinationDirectory:Ljava/io/File;

.field private final mDownloadPool:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final mDownloadSize:Ljava/util/concurrent/atomic/AtomicLong;

.field private final mExceptionSyncPoint:Ljava/lang/Object;

.field private mFirstIOException:Ljava/io/IOException;

.field private final mTerminator:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private mTotalSize:J

.field private final mUseFileCount:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->sThreadLocalBuffer:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .locals 1

    const/4 v0, 0x0

    .line 31
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;-><init>(Ljava/io/File;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Z)V
    .locals 8

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    new-instance v7, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    const/4 v1, 0x4

    const/4 v2, 0x4

    const-wide/16 v3, 0x64

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v7, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadPool:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTerminator:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadSize:Ljava/util/concurrent/atomic/AtomicLong;

    .line 24
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mExceptionSyncPoint:Ljava/lang/Object;

    .line 35
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor$DiscardPolicy;

    invoke-direct {v0}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardPolicy;-><init>()V

    invoke-virtual {v7, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->setRejectedExecutionHandler(Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 36
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDestinationDirectory:Ljava/io/File;

    .line 37
    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mUseFileCount:Z

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Ljava/io/File;
    .locals 0

    .line 18
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDestinationDirectory:Ljava/io/File;

    return-object p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;Ljava/io/IOException;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->downloadFailed(Ljava/io/IOException;)V

    return-void
.end method

.method static synthetic access$200()[B
    .locals 1

    .line 18
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->getThreadLocalBuffer()[B

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Z
    .locals 0

    .line 18
    iget-boolean p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mUseFileCount:Z

    return p0
.end method

.method static synthetic access$400(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Ljava/util/concurrent/atomic/AtomicLong;
    .locals 0

    .line 18
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadSize:Ljava/util/concurrent/atomic/AtomicLong;

    return-object p0
.end method

.method private downloadFailed(Ljava/io/IOException;)V
    .locals 2

    .line 79
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTerminator:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 80
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mExceptionSyncPoint:Ljava/lang/Object;

    monitor-enter v0

    .line 81
    :try_start_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mFirstIOException:Ljava/io/IOException;

    if-nez v1, :cond_0

    .line 82
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mFirstIOException:Ljava/io/IOException;

    .line 83
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mExceptionSyncPoint:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notify()V

    .line 85
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static getThreadLocalBuffer()[B
    .locals 2

    .line 71
    sget-object v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->sThreadLocalBuffer:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_0

    return-object v1

    :cond_0
    const/16 v1, 0x2000

    .line 73
    new-array v1, v1, [B

    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v1
.end method


# virtual methods
.method public awaitFinish(Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 54
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadPool:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    .line 55
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadPool:Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x14

    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTerminator:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 56
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadSize:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    long-to-int v1, v0

    iget-wide v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTotalSize:J

    long-to-int v0, v2

    invoke-interface {p1, v1, v0}, Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;->updateProgress(II)V

    goto :goto_0

    .line 58
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTerminator:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 59
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadPool:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {p1}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 60
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mExceptionSyncPoint:Ljava/lang/Object;

    monitor-enter p1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    :try_start_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mFirstIOException:Ljava/io/IOException;

    if-nez v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mExceptionSyncPoint:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    .line 62
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mFirstIOException:Ljava/io/IOException;

    throw v0

    :catchall_0
    move-exception v0

    .line 63
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception p1

    .line 66
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_2
    return-void
.end method

.method public varargs submitDownload(ILjava/lang/String;Ljava/lang/String;[Ljava/lang/String;)V
    .locals 4

    .line 41
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mUseFileCount:Z

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTotalSize:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTotalSize:J

    goto :goto_0

    .line 42
    :cond_0
    iget-wide v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTotalSize:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTotalSize:J

    .line 43
    :goto_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadPool:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDestinationDirectory:Ljava/io/File;

    invoke-direct {v1, v2, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, p0, p4, v1, p3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;[Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public submitDownload(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;)V
    .locals 4

    .line 47
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mUseFileCount:Z

    if-eqz v0, :cond_0

    .line 48
    iget-wide v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTotalSize:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mTotalSize:J

    .line 49
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->mDownloadPool:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoQueryTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 47
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "This method can only be used in a file-counting ModDownloader"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
