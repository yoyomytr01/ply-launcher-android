.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;
.super Ljava/lang/Object;
.source "IconCacheJanitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final CACHE_BRINGDOWN:J = 0x3200000L

.field public static final CACHE_SIZE_LIMIT:J = 0x6400000L

.field private static sJanitorFuture:Ljava/util/concurrent/Future; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private static sJanitorRan:Z = false


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Ljava/io/File;Ljava/io/File;)I
    .locals 2

    .line 44
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method public static runJanitor()V
    .locals 3

    .line 66
    const-class v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;

    monitor-enter v0

    .line 67
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->sJanitorFuture:Ljava/util/concurrent/Future;

    if-nez v1, :cond_1

    sget-boolean v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->sJanitorRan:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 68
    :cond_0
    sget-object v1, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v1

    sput-object v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->sJanitorFuture:Ljava/util/concurrent/Future;

    .line 69
    monitor-exit v0

    return-void

    .line 67
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    .line 69
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static waitForJanitorToFinish()V
    .locals 4

    .line 77
    const-class v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;

    monitor-enter v0

    .line 78
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->sJanitorFuture:Ljava/util/concurrent/Future;

    if-nez v1, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 80
    :cond_0
    :try_start_1
    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;
    :try_end_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    :try_start_2
    monitor-exit v0

    return-void

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    .line 82
    :goto_0
    new-instance v2, Ljava/lang/RuntimeException;

    const-string v3, "Should not happen!"

    invoke-direct {v2, v3, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :catchall_0
    move-exception v1

    .line 84
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 27
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->getImageCachePath()Ljava/io/File;

    move-result-object v0

    .line 28
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {v0}, Ljava/io/File;->canRead()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 29
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 31
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 33
    array-length v2, v0

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v2, :cond_5

    aget-object v7, v0, v6

    .line 34
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-virtual {v7}, Ljava/io/File;->canRead()Z

    move-result v8

    if-nez v8, :cond_2

    goto :goto_1

    .line 35
    :cond_2
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v4, v8

    .line 36
    invoke-virtual {v7}, Ljava/io/File;->canWrite()Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_1

    .line 37
    :cond_3
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_5
    const-wide/32 v6, 0x6400000

    cmp-long v2, v4, v6

    if-gez v2, :cond_6

    .line 40
    const-string v0, "IconCacheJanitor"

    const-string v1, "Skipping cleanup because there\'s not enough to clean up"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 43
    :cond_6
    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 47
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    const-wide/32 v6, 0x3200000

    cmp-long v2, v4, v6

    if-gez v2, :cond_8

    goto :goto_3

    .line 49
    :cond_8
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 50
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_7

    sub-long/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 55
    :cond_9
    :goto_3
    const-string v0, "IconCacheJanitor"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Cleaned up "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " files"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    const-class v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;

    monitor-enter v0

    const/4 v1, 0x0

    .line 57
    :try_start_0
    sput-object v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->sJanitorFuture:Ljava/util/concurrent/Future;

    const/4 v1, 0x1

    .line 58
    sput-boolean v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/IconCacheJanitor;->sJanitorRan:Z

    .line 59
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_a
    :goto_4
    return-void
.end method
