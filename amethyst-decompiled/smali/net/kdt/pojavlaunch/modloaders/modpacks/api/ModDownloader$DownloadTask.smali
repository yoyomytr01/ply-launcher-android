.class Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;
.super Ljava/lang/Object;
.source "ModDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "DownloadTask"
.end annotation


# instance fields
.field private last:I

.field private final mDestination:Ljava/io/File;

.field private final mDownloadUrls:[Ljava/lang/String;

.field private final mSha1:Ljava/lang/String;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;[Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 113
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 110
    iput p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->last:I

    .line 114
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->mDownloadUrls:[Ljava/lang/String;

    .line 115
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->mDestination:Ljava/io/File;

    .line 116
    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->mSha1:Ljava/lang/String;

    return-void
.end method

.method private tryDownload(Ljava/lang/String;)Ljava/io/IOException;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v3, v0

    const/4 v2, 0x0

    :goto_0
    const/4 v4, 0x5

    if-ge v2, v4, :cond_2

    .line 141
    :try_start_0
    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->mDestination:Ljava/io/File;

    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$200()[B

    move-result-object v4

    invoke-static {p1, v3, v4, p0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    .line 142
    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$300(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$400(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v3

    const-wide/16 v4, 0x1

    invoke-virtual {v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_0
    .catch Ljava/io/InterruptedIOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object v0

    :catch_0
    move-exception v3

    .line 147
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 150
    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-static {v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$300(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 151
    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-static {v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$400(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v4

    iget v5, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->last:I

    neg-int v5, v5

    int-to-long v5, v5

    invoke-virtual {v4, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 152
    iput v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->last:I

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 145
    :catch_1
    new-instance p1, Ljava/lang/InterruptedException;

    invoke-direct {p1}, Ljava/lang/InterruptedException;-><init>()V

    throw p1

    :cond_2
    return-object v3
.end method


# virtual methods
.method synthetic lambda$run$0$net-kdt-pojavlaunch-modloaders-modpacks-api-ModDownloader$DownloadTask(Ljava/lang/String;)Ljava/lang/Void;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->tryDownload(Ljava/lang/String;)Ljava/io/IOException;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 126
    :cond_0
    throw p1
.end method

.method public run()V
    .locals 7

    .line 121
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->mDownloadUrls:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 123
    :try_start_0
    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->mDestination:Ljava/io/File;

    iget-object v5, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->mSha1:Ljava/lang/String;

    new-instance v6, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;Ljava/lang/String;)V

    invoke-static {v4, v5, v6}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->ensureSha1(Ljava/io/File;Ljava/lang/String;Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v3

    .line 132
    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-static {v4, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$100(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;Ljava/io/IOException;)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public updateProgress(II)V
    .locals 2

    .line 160
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-static {p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$300(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 161
    :cond_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    invoke-static {p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->access$400(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p2

    iget v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->last:I

    sub-int v0, p1, v0

    int-to-long v0, v0

    invoke-virtual {p2, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 162
    iput p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$DownloadTask;->last:I

    return-void
.end method
