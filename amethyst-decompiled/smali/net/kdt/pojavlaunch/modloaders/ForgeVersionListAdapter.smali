.class public Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "ForgeVersionListAdapter.java"

# interfaces
.implements Landroid/widget/ExpandableListAdapter;


# instance fields
.field private final mForgeVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mGameVersions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mLayoutInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/view/LayoutInflater;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/view/LayoutInflater;",
            ")V"
        }
    .end annotation

    .line 18
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 19
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 20
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mGameVersions:Ljava/util/List;

    .line 21
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mForgeVersions:Ljava/util/List;

    .line 22
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 23
    const-string v0, "-"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    .line 24
    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 26
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mGameVersions:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    .line 27
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mForgeVersions:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    goto :goto_1

    .line 29
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 30
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mGameVersions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 31
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mForgeVersions:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v0, v1

    .line 33
    :goto_1
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method private getForgeVersion(II)Ljava/lang/String;
    .locals 1

    .line 95
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mForgeVersions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private getGameVersion(I)Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mGameVersions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public getChild(II)Ljava/lang/Object;
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->getForgeVersion(II)Ljava/lang/String;

    move-result-object p1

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

    .line 85
    iget-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p4, 0x1090006

    const/4 v0, 0x0

    invoke-virtual {p3, p4, p5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p4

    .line 86
    :cond_0
    move-object p3, p4

    check-cast p3, Landroid/widget/TextView;

    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->getForgeVersion(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 44
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mForgeVersions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->getGameVersion(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 39
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mGameVersions:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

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

    .line 75
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p3, 0x1090006

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 77
    :cond_0
    move-object p2, p3

    check-cast p2, Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/ForgeVersionListAdapter;->getGameVersion(I)Ljava/lang/String;

    move-result-object p1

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
