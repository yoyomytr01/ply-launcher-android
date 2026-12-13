.class public Lnet/kdt/pojavlaunch/fragments/LWJGL3ifyInstallFragment;
.super Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;
.source "LWJGL3ifyInstallFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment<",
        "Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;",
        ">;"
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "LWJGL3ifyInstallFragment"


# instance fields
.field private modpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    const-string v0, "LWJGL3ifyInstallFragment"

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

    .line 20
    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/LWJGL3ifyInstallFragment;->createAdapter(Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;

    move-result-object p1

    return-object p1
.end method

.method public createAdapter(Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;
    .locals 1

    .line 65
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyVersionListAdapter;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyVersionListAdapter;-><init>(Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;Landroid/view/LayoutInflater;)V

    return-object v0
.end method

.method public createDownloadTask(Ljava/lang/Object;Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)Ljava/lang/Runnable;
    .locals 2

    .line 75
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/LWJGL3ifyInstallFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, p2, p1, v1}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;Landroid/app/Activity;)V

    return-object v0
.end method

.method public getNoDataMsg()I
    .locals 1

    const v0, 0x7f100147

    return v0
.end method

.method public getTitleText()I
    .locals 1

    const v0, 0x7f1001dc

    return v0
.end method

.method public bridge synthetic loadVersionList()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/LWJGL3ifyInstallFragment;->loadVersionList()Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;

    move-result-object v0

    return-object v0
.end method

.method public loadVersionList()Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/LWJGL3ifyInstallFragment;->modpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;->getLWJGL3ifyVersionList(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;)Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyVersionList;

    move-result-object v0

    return-object v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 2

    .line 26
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->onAttach(Landroid/content/Context;)V

    .line 27
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;

    const v1, 0x7f100075

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CommonApi;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/fragments/LWJGL3ifyInstallFragment;->modpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    return-void
.end method

.method public onDownloadFinished(Landroid/content/Context;Ljava/io/File;)V
    .locals 0

    return-void
.end method
