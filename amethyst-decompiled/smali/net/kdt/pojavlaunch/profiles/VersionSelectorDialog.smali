.class public Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog;
.super Ljava/lang/Object;
.source "VersionSelectorDialog.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$open$0(Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;Landroidx/appcompat/app/AlertDialog;Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 31
    invoke-virtual {p0, p5, p6}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->getChild(II)Ljava/lang/String;

    move-result-object p3

    .line 32
    invoke-virtual {p0, p5}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->isSnapshotSelected(I)Z

    move-result p0

    invoke-interface {p1, p3, p0}, Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;->onVersionSelected(Ljava/lang/String;Z)V

    .line 33
    invoke-virtual {p2}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    const/4 p0, 0x1

    return p0
.end method

.method public static open(Landroid/content/Context;ZLnet/kdt/pojavlaunch/profiles/VersionSelectorListener;)V
    .locals 4

    .line 17
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 18
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0025

    const/4 v3, 0x0

    .line 19
    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    .line 20
    const-string v2, "release_table"

    invoke-static {v2}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getValue(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList;

    if-eqz v2, :cond_1

    .line 22
    iget-object v3, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList;->versions:[Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    if-nez v3, :cond_0

    goto :goto_0

    .line 23
    :cond_0
    iget-object v2, v2, Lnet/kdt/pojavlaunch/JMinecraftVersionList;->versions:[Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v2, 0x0

    .line 22
    new-array v2, v2, [Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    .line 24
    :goto_1
    new-instance v3, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;

    invoke-direct {v3, v2, p1, p0}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;-><init>([Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;ZLandroid/content/Context;)V

    .line 26
    invoke-virtual {v1, v3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 27
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 28
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p0

    .line 30
    new-instance p1, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;

    invoke-direct {p1, v3, p2, p0}, Lnet/kdt/pojavlaunch/profiles/VersionSelectorDialog$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;Lnet/kdt/pojavlaunch/profiles/VersionSelectorListener;Landroidx/appcompat/app/AlertDialog;)V

    invoke-virtual {v1, p1}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    return-void
.end method
