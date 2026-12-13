.class final Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;
.super Ljava/lang/Object;
.source "MinecraftDownloader.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DownloaderTask"
.end annotation


# instance fields
.field private final mDownloadClass:I

.field private final mDownloadSize:J

.field private mLastCurr:I

.field private final mSkipIfFailed:Z

.field private final mTargetPath:Ljava/io/File;

.field private mTargetSha1:Ljava/lang/String;

.field private final mTargetUrl:Ljava/lang/String;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;Ljava/io/File;ILjava/lang/String;Ljava/lang/String;JZ)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 473
    iput-object p1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 474
    iput-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetPath:Ljava/io/File;

    .line 475
    iput-object p4, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetUrl:Ljava/lang/String;

    .line 476
    iput-object p5, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    .line 477
    iput p3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mDownloadClass:I

    .line 478
    iput-wide p6, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mDownloadSize:J

    .line 479
    iput-boolean p8, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mSkipIfFailed:Z

    return-void
.end method

.method private downloadFile()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 583
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetPath:Ljava/io/File;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    new-instance v2, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;)V

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->ensureSha1(Ljava/io/File;Ljava/lang/String;Ljava/util/concurrent/Callable;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 589
    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mSkipIfFailed:Z

    if-eqz v1, :cond_0

    .line 591
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$300(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    return-void

    .line 589
    :cond_0
    throw v0
.end method

.method private downloadSha1()Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 483
    iget v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mDownloadClass:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetUrl:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".sha1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->downloadStringMirrored(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 486
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 488
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 490
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v3, 0x28

    if-eq v1, v3, :cond_1

    return-object v2

    :cond_1
    return-object v0
.end method

.method private finishWithoutDownloading()V
    .locals 3

    .line 595
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$300(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 596
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$400(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    iget-wide v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mDownloadSize:J

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    return-void
.end method

.method private runCatching()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 557
    iget v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mDownloadClass:I

    if-nez v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 559
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->tryGetLibrarySha1()V

    .line 561
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 562
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->verifyFileSha1()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 564
    iput-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    .line 566
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->finishWithoutDownloading()V

    goto :goto_0

    .line 567
    :cond_2
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->downloadFile()V

    :goto_0
    return-void
.end method

.method private tryGetLibrarySha1()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Deleting invalid hash from cache: "

    const-string v1, "Reading Hash from cache: "

    const-string v2, "Saving hash: "

    .line 502
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "/sha1hashes"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 503
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetUrl:Ljava/lang/String;

    invoke-static {v6}, Lnet/kdt/pojavlaunch/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".sha"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 506
    iget-object v5, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-static {v5}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$000(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Z

    move-result v5

    const/4 v6, 0x0

    const-string v7, "MinecraftDownloader"

    if-eqz v5, :cond_4

    sget-boolean v5, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CHECK_LIBRARY_SHA:Z

    if-nez v5, :cond_0

    goto/16 :goto_3

    .line 524
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->downloadSha1()Ljava/lang/String;

    move-result-object v6

    .line 526
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$100(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    const-wide/16 v8, 0x28

    invoke-virtual {v0, v8, v9}, Ljava/util/concurrent/atomic/AtomicLong;->getAndAdd(J)J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 528
    const-string v1, "Failed to download hash"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 529
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 530
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Deleting failed hash download from cache: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 531
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    :cond_1
    :goto_0
    if-eqz v6, :cond_3

    .line 535
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Got hash: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetUrl:Ljava/lang/String;

    invoke-static {v5}, Lnet/kdt/pojavlaunch/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 536
    iput-object v6, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    .line 537
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    .line 538
    invoke-virtual {v3}, Ljava/io/File;->mkdir()Z

    .line 540
    :cond_2
    new-instance v0, Ljava/io/FileWriter;

    invoke-direct {v0, v4}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 541
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetUrl:Ljava/lang/String;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 542
    invoke-virtual {v0, v6}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 543
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V

    goto :goto_2

    :catchall_0
    move-exception v1

    .line 540
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1

    :cond_3
    :goto_2
    return-void

    .line 507
    :cond_4
    :goto_3
    :try_start_3
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_3
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_3} :catch_1

    .line 508
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    if-eqz v3, :cond_5

    .line 510
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4

    .line 511
    :cond_5
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 512
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 513
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 515
    :cond_6
    :goto_4
    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_5} :catch_1

    goto :goto_6

    :catchall_2
    move-exception v0

    .line 507
    :try_start_6
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception v1

    :try_start_7
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v0
    :try_end_7
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_7} :catch_1

    .line 516
    :catch_1
    iput-object v6, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    .line 517
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to read hash for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_6
    return-void
.end method

.method private verifyFileSha1()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 572
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetPath:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetPath:Ljava/io/File;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetSha1:Ljava/lang/String;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/Tools;->compareSHA1(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 573
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->finishWithoutDownloading()V

    goto :goto_0

    .line 577
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->downloadFile()V

    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$downloadFile$0$net-kdt-pojavlaunch-tasks-MinecraftDownloader$DownloaderTask()Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 584
    iget v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mDownloadClass:I

    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetUrl:Ljava/lang/String;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mTargetPath:Ljava/io/File;

    .line 585
    invoke-static {}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$500()[B

    move-result-object v3

    .line 584
    invoke-static {v0, v1, v2, v3, p0}, Lnet/kdt/pojavlaunch/mirrors/DownloadMirror;->downloadFileMirrored(ILjava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method public run()V
    .locals 2

    .line 550
    :try_start_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->runCatching()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 552
    iget-object v1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$200(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicReference;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public updateProgress(II)V
    .locals 3

    .line 601
    iget p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mLastCurr:I

    sub-int p2, p1, p2

    .line 602
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$400(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object v0

    int-to-long v1, p2

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 603
    iget-object p2, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->this$0:Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;

    invoke-static {p2}, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;->access$100(Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader;)Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p2

    invoke-virtual {p2, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 604
    iput p1, p0, Lnet/kdt/pojavlaunch/tasks/MinecraftDownloader$DownloaderTask;->mLastCurr:I

    return-void
.end method
