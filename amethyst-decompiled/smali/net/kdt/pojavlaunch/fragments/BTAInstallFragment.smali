.class public Lnet/kdt/pojavlaunch/fragments/BTAInstallFragment;
.super Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;
.source "BTAInstallFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment<",
        "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;",
        ">;"
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "BTAInstallFragment"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 20
    const-string v0, "BTAInstallFragment"

    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic createAdapter(Ljava/lang/Object;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 16
    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/BTAInstallFragment;->createAdapter(Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;

    move-result-object p1

    return-object p1
.end method

.method public createAdapter(Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;
    .locals 1

    .line 40
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;-><init>(Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;Landroid/view/LayoutInflater;)V

    return-object v0
.end method

.method public createDownloadTask(Ljava/lang/Object;Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)Ljava/lang/Runnable;
    .locals 1

    .line 45
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    invoke-direct {v0, p2, p1}, Lnet/kdt/pojavlaunch/modloaders/BTADownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;)V

    return-object v0
.end method

.method public getNoDataMsg()I
    .locals 1

    const v0, 0x7f100147

    return v0
.end method

.method public getTitleText()I
    .locals 1

    const v0, 0x7f1001db

    return v0
.end method

.method public bridge synthetic loadVersionList()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 16
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/BTAInstallFragment;->loadVersionList()Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;

    move-result-object v0

    return-object v0
.end method

.method public loadVersionList()Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 35
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/BTAUtils;->downloadVersionList()Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;

    move-result-object v0

    return-object v0
.end method

.method public onDownloadFinished(Landroid/content/Context;Ljava/io/File;)V
    .locals 0

    return-void
.end method
