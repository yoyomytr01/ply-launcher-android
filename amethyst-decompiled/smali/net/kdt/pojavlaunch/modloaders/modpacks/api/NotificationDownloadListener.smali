.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;
.super Ljava/lang/Object;
.source "NotificationDownloadListener.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mIntent:Landroid/content/Intent;

.field private final mModLoader:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;)V
    .locals 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mModLoader:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    .line 22
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mContext:Landroid/content/Context;

    .line 23
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lnet/kdt/pojavlaunch/LauncherActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mIntent:Landroid/content/Intent;

    return-void
.end method

.method private sendEmptyNotification(I)V
    .locals 1

    .line 55
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;I)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private sendIntentNotification(I)V
    .locals 1

    .line 45
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;I)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$sendEmptyNotification$1$net-kdt-pojavlaunch-modloaders-modpacks-api-NotificationDownloadListener(I)V
    .locals 6

    .line 55
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mIntent:Landroid/content/Intent;

    const/4 v4, 0x3

    const/4 v5, 0x3

    const v1, 0x7f100155

    move v2, p1

    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/utils/NotificationUtils;->sendBasicNotification(Landroid/content/Context;IILandroid/content/Intent;II)V

    return-void
.end method

.method synthetic lambda$sendIntentNotification$0$net-kdt-pojavlaunch-modloaders-modpacks-api-NotificationDownloadListener(I)V
    .locals 6

    .line 45
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mIntent:Landroid/content/Intent;

    const/4 v4, 0x3

    const/4 v5, 0x3

    const v1, 0x7f100155

    move v2, p1

    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/utils/NotificationUtils;->sendBasicNotification(Landroid/content/Context;IILandroid/content/Intent;II)V

    return-void
.end method

.method public onDataNotAvailable()V
    .locals 1

    const v0, 0x7f100153

    .line 36
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->sendEmptyNotification(I)V

    return-void
.end method

.method public onDownloadError(Ljava/lang/Exception;)V
    .locals 2

    .line 41
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mContext:Landroid/content/Context;

    const v1, 0x7f100152

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/Tools;->showErrorRemote(Landroid/content/Context;ILjava/lang/Throwable;)V

    return-void
.end method

.method public onDownloadFinished(Ljava/io/File;)V
    .locals 2

    .line 28
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mModLoader:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->requiresGuiInstallation()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 29
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->mModLoader:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModloaderInstallTracker;->saveModLoader(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;Ljava/io/File;)V

    const p1, 0x7f100154

    .line 30
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/NotificationDownloadListener;->sendIntentNotification(I)V

    :cond_0
    return-void
.end method
