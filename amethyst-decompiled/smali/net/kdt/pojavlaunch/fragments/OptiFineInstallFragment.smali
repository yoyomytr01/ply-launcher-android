.class public Lnet/kdt/pojavlaunch/fragments/OptiFineInstallFragment;
.super Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;
.source "OptiFineInstallFragment.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment<",
        "Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;",
        ">;"
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "OptiFineInstallFragment"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    const-string v0, "OptiFineInstallFragment"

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

    .line 18
    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/fragments/OptiFineInstallFragment;->createAdapter(Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;

    move-result-object p1

    return-object p1
.end method

.method public createAdapter(Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;Landroid/view/LayoutInflater;)Landroid/widget/ExpandableListAdapter;
    .locals 1

    .line 39
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;-><init>(Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;Landroid/view/LayoutInflater;)V

    return-object v0
.end method

.method public createDownloadTask(Ljava/lang/Object;Lnet/kdt/pojavlaunch/modloaders/ModloaderListenerProxy;)Ljava/lang/Runnable;
    .locals 2

    .line 44
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/OptiFineInstallFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, p1, p2, v1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineDownloadTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;Lnet/kdt/pojavlaunch/modloaders/ModloaderDownloadListener;Landroid/app/Activity;)V

    return-object v0
.end method

.method public getNoDataMsg()I
    .locals 1

    const v0, 0x7f10017d

    return v0
.end method

.method public getTitleText()I
    .locals 1

    const v0, 0x7f10017f

    return v0
.end method

.method public bridge synthetic loadVersionList()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/fragments/OptiFineInstallFragment;->loadVersionList()Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    move-result-object v0

    return-object v0
.end method

.method public loadVersionList()Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils;->downloadOptiFineVersions()Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    move-result-object v0

    return-object v0
.end method

.method public onDownloadFinished(Landroid/content/Context;Ljava/io/File;)V
    .locals 2

    .line 49
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 50
    invoke-static {v0, p2}, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils;->addAutoInstallArgs(Landroid/content/Intent;Ljava/io/File;)V

    .line 51
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
