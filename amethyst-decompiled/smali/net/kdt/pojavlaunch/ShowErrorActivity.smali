.class public Lnet/kdt/pojavlaunch/ShowErrorActivity;
.super Landroid/app/Activity;
.source "ShowErrorActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;
    }
.end annotation


# static fields
.field private static final ERROR_ACTIVITY_REMOTE_TASK:Ljava/lang/String; = "remoteTask"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static installRemoteDialogHandling(Landroid/app/Activity;Landroid/app/AlertDialog$Builder;)V
    .locals 1

    .line 77
    instance-of v0, p0, Lnet/kdt/pojavlaunch/ShowErrorActivity;

    if-eqz v0, :cond_0

    .line 78
    new-instance v0, Lnet/kdt/pojavlaunch/ShowErrorActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/ShowErrorActivity$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    :cond_0
    return-void
.end method

.method static synthetic lambda$installRemoteDialogHandling$0(Landroid/app/Activity;Landroid/content/DialogInterface;)V
    .locals 0

    .line 78
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 23
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 24
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ShowErrorActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_0

    .line 26
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ShowErrorActivity;->finish()V

    return-void

    .line 29
    :cond_0
    const-string v0, "remoteTask"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;

    if-nez p1, :cond_1

    .line 31
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/ShowErrorActivity;->finish()V

    return-void

    .line 34
    :cond_1
    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/ShowErrorActivity$RemoteErrorTask;->executeWithActivity(Landroid/app/Activity;)V

    return-void
.end method
