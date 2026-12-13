.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;
.super Ljava/lang/Object;
.source "SelfReferencingFuture.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;
    }
.end annotation


# instance fields
.field private final mFutureInterface:Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;

.field private final mFutureLock:Ljava/lang/Object;

.field private mMyFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$Hd2dVhlQwLIGkH62Acf8vHb4yh4(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;)V
    .locals 0

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->run()V

    return-void
.end method

.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;)V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mFutureLock:Ljava/lang/Object;

    .line 14
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mFutureInterface:Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;

    return-void
.end method

.method private run()V
    .locals 2

    .line 28
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mFutureLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    :try_start_1
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mMyFuture:Ljava/util/concurrent/Future;

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mFutureLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 30
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    :try_start_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mFutureInterface:Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mMyFuture:Ljava/util/concurrent/Future;

    invoke-interface {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;->run(Ljava/util/concurrent/Future;)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 30
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0

    .line 33
    :catch_0
    const-string v0, "SelfReferencingFuture"

    const-string v1, "Interrupted while acquiring own Future"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public startOnExecutor(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/Future;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/ExecutorService;",
            ")",
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation

    .line 18
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1

    .line 19
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mFutureLock:Ljava/lang/Object;

    monitor-enter v0

    .line 20
    :try_start_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mMyFuture:Ljava/util/concurrent/Future;

    .line 21
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->mFutureLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notify()V

    .line 22
    monitor-exit v0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method
