.class public Lnet/kdt/pojavlaunch/fragments/ForgeInstallFragment;
.super Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;
.source "ForgeInstallFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment<",
        "Ljava/util/List<",
        "Ljava/lang/String;",
        ">;>;"
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "ForgeInstallFragment"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    const-string v0, "ForgeInstallFragment"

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

    .line 22
    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/ForgeInstallFragment;->createAdapter(Ljava/util/List;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;

    move-result-object p1

    return-object p1
.end method

.method public createAdapter(Ljava/util/List;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/view/LayoutInflater;",
            ")",
            "Landroid/widget/ExpandableListAdapter;"
        }
    .end annotation

    .line 50
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;-><init>(Ljava/util/List;Landroid/view/LayoutInflater;)V

    return-object v0
.end method

.method public createDownloadTask(Ljava/lang/Object;Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)Ljava/lang/Runnable;
    .locals 1

    .line 55
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;

    check-cast p1, Ljava/lang/String;

    invoke-direct {v0, p2, p1}, Lnet/kdt/pojavlaunch/modloaders/ForgeDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Ljava/lang/String;)V

    return-object v0
.end method

.method public getNoDataMsg()I
    .locals 1

    const v0, 0x7f1000b2

    return v0
.end method

.method public getTitleText()I
    .locals 1

    const v0, 0x7f1000b5

    return v0
.end method

.method public bridge synthetic loadVersionList()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 22
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/ForgeInstallFragment;->loadVersionList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public loadVersionList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 45
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/ForgeUtils;->downloadForgeVersions()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public onAttach(Landroid/content/Context;)V
    .locals 0

    .line 30
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->onAttach(Landroid/content/Context;)V

    return-void
.end method

.method public onDownloadFinished(Landroid/content/Context;Ljava/io/File;)V
    .locals 2

    .line 60
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v1, 0x1

    .line 61
    invoke-static {v0, p2, v1}, Lnet/kdt/pojavlaunch/modloaders/ForgeUtils;->addAutoInstallArgs(Landroid/content/Intent;Ljava/io/File;Z)V

    .line 62
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
