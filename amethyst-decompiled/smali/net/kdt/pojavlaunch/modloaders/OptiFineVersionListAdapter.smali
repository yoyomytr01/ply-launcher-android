.class public Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "OptiFineVersionListAdapter.java"

# interfaces
.implements Landroid/widget/ExpandableListAdapter;


# instance fields
.field private final mLayoutInflater:Landroid/view/LayoutInflater;

.field private final mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;Landroid/view/LayoutInflater;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 16
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    .line 17
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getChild(II)Ljava/lang/Object;
    .locals 1

    .line 37
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->optifineVersions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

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

    .line 68
    iget-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p4, 0x1090006

    const/4 v0, 0x0

    invoke-virtual {p3, p4, p5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p4

    .line 69
    :cond_0
    move-object p3, p4

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersion;->versionName:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 27
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->optifineVersions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 32
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->minecraftVersions:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 22
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->mOptiFineVersions:Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/OptiFineUtils$OptiFineVersions;->minecraftVersions:Ljava/util/List;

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

    .line 58
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p3, 0x1090006

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 60
    :cond_0
    move-object p2, p3

    check-cast p2, Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/OptiFineVersionListAdapter;->getGroup(I)Ljava/lang/Object;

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
