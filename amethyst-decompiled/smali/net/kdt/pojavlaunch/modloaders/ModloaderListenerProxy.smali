.class public Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;
.super Ljava/lang/Object;
.source "ModloaderListenerProxy.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;


# static fields
.field public static final PROXY_RESULT_ERROR:I = 0x2

.field public static final PROXY_RESULT_FINISHED:I = 0x0

.field public static final PROXY_RESULT_NONE:I = -0x1

.field public static final PROXY_RESULT_NOT_AVAILABLE:I = 0x1


# instance fields
.field private mDestinationListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

.field private mProxyResult:I

.field private mProxyResultObject:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 12
    iput v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResult:I

    return-void
.end method


# virtual methods
.method public declared-synchronized attachListener(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;)V
    .locals 2

    monitor-enter p0

    .line 45
    :try_start_0
    iget v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResult:I

    if-eqz v0, :cond_2

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 53
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResultObject:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Exception;

    invoke-interface {p1, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    goto :goto_0

    .line 50
    :cond_1
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V

    goto :goto_0

    .line 47
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResultObject:Ljava/lang/Object;

    check-cast v0, Ljava/io/File;

    invoke-interface {p1, v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadFinished(Ljava/io/File;)V

    .line 56
    :goto_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mDestinationListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized detachListener()V
    .locals 1

    monitor-enter p0

    const/4 v0, 0x0

    .line 59
    :try_start_0
    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mDestinationListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 60
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized onDataNotAvailable()V
    .locals 1

    monitor-enter p0

    .line 26
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mDestinationListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    if-eqz v0, :cond_0

    .line 27
    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDataNotAvailable()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 29
    iput v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResult:I

    const/4 v0, 0x0

    .line 30
    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResultObject:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized onDownloadError(Ljava/lang/Exception;)V
    .locals 1

    monitor-enter p0

    .line 36
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mDestinationListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    if-eqz v0, :cond_0

    .line 37
    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadError(Ljava/lang/Exception;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    .line 39
    iput v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResult:I

    .line 40
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResultObject:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized onDownloadFinished(Ljava/io/File;)V
    .locals 1

    monitor-enter p0

    .line 16
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mDestinationListener:Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;

    if-eqz v0, :cond_0

    .line 17
    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;->onDownloadFinished(Ljava/io/File;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 19
    iput v0, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResult:I

    .line 20
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;->mProxyResultObject:Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method
