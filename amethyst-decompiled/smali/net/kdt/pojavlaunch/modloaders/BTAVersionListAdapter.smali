.class public Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "BTAVersionListAdapter.java"

# interfaces
.implements Landroid/widget/ExpandableListAdapter;


# instance fields
.field private final mGroupNames:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mGroups:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mLayoutInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;Landroid/view/LayoutInflater;)V
    .locals 3

    .line 21
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 22
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 23
    invoke-virtual {p2}, Landroid/view/LayoutInflater;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 24
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mGroupNames:Ljava/util/ArrayList;

    .line 25
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mGroups:Ljava/util/ArrayList;

    .line 26
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->testedVersions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const v1, 0x7f10002c

    .line 27
    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 28
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->testedVersions:Ljava/util/List;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 30
    :cond_0
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->untestedVersions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const v1, 0x7f10002e

    .line 31
    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 32
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->untestedVersions:Ljava/util/List;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    :cond_1
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->nightlyVersions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const v1, 0x7f10002d

    .line 35
    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 36
    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersionList;->nightlyVersions:Ljava/util/List;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->trimToSize()V

    .line 39
    invoke-virtual {v2}, Ljava/util/ArrayList;->trimToSize()V

    return-void
.end method


# virtual methods
.method public bridge synthetic getChild(II)Ljava/lang/Object;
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
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->getChild(II)Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    move-result-object p1

    return-object p1
.end method

.method public getChild(II)Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;
    .locals 1

    .line 59
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    return-object p1
.end method

.method public getChildId(II)J
    .locals 0

    int-to-long p1, p2

    return-wide p1
.end method

.method public getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p4, :cond_0

    .line 90
    iget-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p4, 0x1090006

    const/4 v0, 0x0

    invoke-virtual {p3, p4, p5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p4

    .line 91
    :cond_0
    move-object p3, p4

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->getChild(II)Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/BTAUtils$BTAVersion;->versionName:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 49
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 54
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mGroupNames:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 44
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getGroupId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getGroupView(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    if-nez p3, :cond_0

    .line 80
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p3, 0x1090006

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 82
    :cond_0
    move-object p2, p3

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/BTAVersionListAdapter;->getGroup(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p3
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isChildSelectable(II)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
