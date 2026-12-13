.class public Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;
.super Ljava/lang/Object;
.source "ShowErrorActivity.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/ShowErrorActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "RemoteErrorTask"
.end annotation


# instance fields
.field private final mRolledMsg:Ljava/lang/String;

.field private final mThrowable:Ljava/lang/Throwable;


# direct methods
.method public constructor <init>(Ljava/lang/Throwable;Ljava/lang/String;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;->mThrowable:Ljava/lang/Throwable;

    .line 44
    iput-object p2, p0, Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;->mRolledMsg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public executeWithActivity(Landroid/app/Activity;)V
    .locals 3

    .line 49
    iget-object v0, p0, Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;->mThrowable:Ljava/lang/Throwable;

    instance-of v1, v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;

    if-eqz v1, :cond_0

    .line 50
    check-cast v0, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/lifecycle/ContextExecutorTask;->executeWithActivity(Landroid/app/Activity;)V

    goto :goto_0

    .line 52
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;->mRolledMsg:Ljava/lang/String;

    instance-of v2, p1, Lnet/kdt/pojavlaunch/ShowErrorActivity;

    invoke-static {p1, v1, v0, v2}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Throwable;Z)V

    :goto_0
    return-void
.end method

.method public executeWithApplication(Landroid/content/Context;)V
    .locals 6

    .line 58
    new-instance v3, Landroid/content/Intent;

    const-class v0, Lnet/kdt/pojavlaunch/ShowErrorActivity;

    invoke-direct {v3, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 59
    const-string v0, "remoteTask"

    invoke-virtual {v3, v0, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const/4 v4, 0x4

    const/4 v5, 0x4

    const v1, 0x7f100176

    const v2, 0x7f100177

    move-object v0, p1

    .line 60
    invoke-static/range {v0 .. v5}, Lnet/kdt/pojavlaunch/utils/NotificationUtils;->sendBasicNotification(Landroid/content/Context;IILandroid/content/Intent;II)V

    return-void
.end method
