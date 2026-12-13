.class public Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;
.super Ljava/lang/Object;
.source "ContextExecutor.java"


# static fields
.field private static sActivity:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static sApplication:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Application;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static clearActivity()V
    .locals 1

    .line 50
    sget-object v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->sActivity:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 51
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    :cond_0
    return-void
.end method

.method public static clearApplication()V
    .locals 1

    .line 67
    sget-object v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->sApplication:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    .line 68
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->clear()V

    :cond_0
    return-void
.end method

.method public static execute(Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;)V
    .locals 1

    .line 21
    new-instance v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static executeOnUiThread(Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;)V
    .locals 1

    .line 25
    sget-object v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->sActivity:Ljava/lang/ref/WeakReference;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->getWeakReference(Ljava/lang/ref/WeakReference;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 27
    invoke-interface {p0, v0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;->executeWithActivity(Landroid/app/Activity;)V

    return-void

    .line 30
    :cond_0
    sget-object v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->sApplication:Ljava/lang/ref/WeakReference;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->getWeakReference(Ljava/lang/ref/WeakReference;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    if-eqz v0, :cond_1

    .line 32
    invoke-interface {p0, v0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;->executeWithApplication(Landroid/content/Context;)V

    return-void

    .line 34
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "ContextExecutor.execute() called before Application.onCreate!"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$execute$0(Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;)V
    .locals 0

    .line 21
    invoke-static {p0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->executeOnUiThread(Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;)V

    return-void
.end method

.method public static setActivity(Landroid/app/Activity;)V
    .locals 1

    .line 43
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->sActivity:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static setApplication(Landroid/app/Application;)V
    .locals 1

    .line 59
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->sApplication:Ljava/lang/ref/WeakReference;

    return-void
.end method
