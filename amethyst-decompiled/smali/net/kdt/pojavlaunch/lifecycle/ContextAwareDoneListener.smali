.class public Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;
.super Ljava/lang/Object;
.source "ContextAwareDoneListener.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/tasks/AsyncMinecraftDownloader$DoneListener;
.implements Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;


# instance fields
.field private final mErrorString:Ljava/lang/String;

.field private final mNormalizedVersionid:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f1000f2

    .line 23
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;->mErrorString:Ljava/lang/String;

    .line 24
    iput-object p2, p0, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;->mNormalizedVersionid:Ljava/lang/String;

    return-void
.end method

.method private createGameStartIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 2

    .line 28
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/MainActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 29
    const-string p1, "intent_version"

    iget-object v1, p0, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;->mNormalizedVersionid:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p1, 0x20000000

    .line 30
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    return-object v0
.end method


# virtual methods
.method public executeWithActivity(Landroid/app/Activity;)V
    .locals 1

    .line 47
    :try_start_0
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;->createGameStartIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v0

    .line 48
    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 49
    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 50
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 52
    invoke-virtual {p1}, Landroid/app/Activity;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method public executeWithApplication(Landroid/content/Context;)V
    .locals 6

    .line 58
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;->createGameStartIntent(Landroid/content/Context;)Landroid/content/Intent;

    move-result-object v3

    const/4 v4, 0x5

    const/4 v5, 0x5

    const v1, 0x7f100174

    const v2, 0x7f100175

    move-object v0, p1

    .line 63
    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/utils/NotificationUtils;->sendBasicNotification(Landroid/content/Context;IILandroid/content/Intent;II)V

    return-void
.end method

.method synthetic lambda$onDownloadDone$0$net-kdt-pojavlaunch-lifecycle-ContextAwareDoneListener()V
    .locals 0

    .line 36
    invoke-static {p0}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutor;->execute(Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;)V

    return-void
.end method

.method public onDownloadDone()V
    .locals 1

    .line 36
    new-instance v0, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->waitUntilDone(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onDownloadFailed(Ljava/lang/Throwable;)V
    .locals 1

    .line 41
    iget-object v0, p0, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;->mErrorString:Ljava/lang/String;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
