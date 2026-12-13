.class public Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "VersionListAdapter.java"

# interfaces
.implements Landroid/widget/ExpandableListAdapter;


# instance fields
.field private final mData:[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/List<",
            "*>;"
        }
    .end annotation
.end field

.field private final mGroups:[Ljava/lang/String;

.field private final mHideCustomVersions:Z

.field private final mInstalledVersions:[Ljava/lang/String;

.field private final mLayoutInflater:Landroid/view/LayoutInflater;

.field private final mSnapshotListPosition:I


# direct methods
.method public constructor <init>([Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;ZLandroid/content/Context;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    .line 30
    invoke-direct/range {p0 .. p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    move/from16 v3, p2

    .line 31
    iput-boolean v3, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mHideCustomVersions:Z

    .line 32
    const-string v3, "layout_inflater"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/LayoutInflater;

    iput-object v3, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    .line 34
    new-instance v3, Lnet/kdt/pojavlaunch/utils/FilteredSubList;

    new-instance v4, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v3, v1, v4}, Lnet/kdt/pojavlaunch/utils/FilteredSubList;-><init>([Ljava/lang/Object;Lnet/kdt/pojavlaunch/utils/FilteredSubList$BasicPredicate;)V

    .line 35
    new-instance v4, Lnet/kdt/pojavlaunch/utils/FilteredSubList;

    new-instance v5, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda1;-><init>()V

    invoke-direct {v4, v1, v5}, Lnet/kdt/pojavlaunch/utils/FilteredSubList;-><init>([Ljava/lang/Object;Lnet/kdt/pojavlaunch/utils/FilteredSubList$BasicPredicate;)V

    .line 36
    new-instance v5, Lnet/kdt/pojavlaunch/utils/FilteredSubList;

    new-instance v6, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda2;

    invoke-direct {v6}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {v5, v1, v6}, Lnet/kdt/pojavlaunch/utils/FilteredSubList;-><init>([Ljava/lang/Object;Lnet/kdt/pojavlaunch/utils/FilteredSubList$BasicPredicate;)V

    .line 37
    new-instance v6, Lnet/kdt/pojavlaunch/utils/FilteredSubList;

    new-instance v7, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda3;

    invoke-direct {v7}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {v6, v1, v7}, Lnet/kdt/pojavlaunch/utils/FilteredSubList;-><init>([Ljava/lang/Object;Lnet/kdt/pojavlaunch/utils/FilteredSubList$BasicPredicate;)V

    .line 40
    new-instance v1, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_NEW:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "/versions"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mInstalledVersions:[Ljava/lang/String;

    if-eqz v1, :cond_0

    .line 42
    invoke-static {v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 44
    :cond_0
    invoke-direct/range {p0 .. p0}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->areInstalledVersionsAvailable()Z

    move-result v7

    const/4 v8, 0x4

    const/4 v10, 0x0

    const v11, 0x7f100127

    const v12, 0x7f100128

    const v13, 0x7f10012a

    const v14, 0x7f100129

    const/4 v15, 0x2

    const/4 v9, 0x1

    if-nez v7, :cond_1

    .line 46
    invoke-virtual {v2, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 47
    invoke-virtual {v2, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 48
    invoke-virtual {v2, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 49
    invoke-virtual {v2, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v7, v12, v2}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mGroups:[Ljava/lang/String;

    .line 51
    new-array v1, v8, [Ljava/util/List;

    aput-object v3, v1, v10

    aput-object v4, v1, v9

    aput-object v5, v1, v15

    const/4 v2, 0x3

    aput-object v6, v1, v2

    iput-object v1, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mData:[Ljava/util/List;

    .line 52
    iput v9, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mSnapshotListPosition:I

    goto :goto_0

    :cond_1
    const v7, 0x7f100126

    .line 55
    invoke-virtual {v2, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 56
    invoke-virtual {v2, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 57
    invoke-virtual {v2, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    .line 58
    invoke-virtual {v2, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    .line 59
    invoke-virtual {v2, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v7, v14, v13, v12, v2}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mGroups:[Ljava/lang/String;

    const/4 v2, 0x5

    .line 61
    new-array v2, v2, [Ljava/util/List;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    aput-object v1, v2, v10

    aput-object v3, v2, v9

    aput-object v4, v2, v15

    const/4 v1, 0x3

    aput-object v5, v2, v1

    aput-object v6, v2, v8

    iput-object v2, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mData:[Ljava/util/List;

    .line 62
    iput v15, v0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mSnapshotListPosition:I

    :goto_0
    return-void
.end method

.method private areInstalledVersionsAvailable()Z
    .locals 2

    .line 132
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mHideCustomVersions:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 133
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mInstalledVersions:[Ljava/lang/String;

    if-eqz v0, :cond_1

    array-length v0, v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method private isInstalledVersionSelected(I)Z
    .locals 0

    if-nez p1, :cond_0

    .line 137
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->areInstalledVersionsAvailable()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method static synthetic lambda$new$0(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Z
    .locals 1

    .line 34
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->type:Ljava/lang/String;

    const-string v0, "release"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$1(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Z
    .locals 1

    .line 35
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->type:Ljava/lang/String;

    const-string v0, "snapshot"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$2(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Z
    .locals 1

    .line 36
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->type:Ljava/lang/String;

    const-string v0, "old_beta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$3(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)Z
    .locals 1

    .line 37
    iget-object p0, p0, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->type:Ljava/lang/String;

    const-string v0, "old_alpha"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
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

    .line 20
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->getChild(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getChild(II)Ljava/lang/String;
    .locals 1

    .line 83
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->isInstalledVersionSelected(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    iget-object p1, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mInstalledVersions:[Ljava/lang/String;

    aget-object p1, p1, p2

    return-object p1

    .line 86
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mData:[Ljava/util/List;

    aget-object p1, v0, p1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;->id:Ljava/lang/String;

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

    .line 117
    iget-object p3, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p4, 0x1090006

    const/4 v0, 0x0

    invoke-virtual {p3, p4, p5, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p4

    .line 118
    :cond_0
    move-object p3, p4

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->getChild(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 73
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mData:[Ljava/util/List;

    aget-object p1, v0, p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 78
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mData:[Ljava/util/List;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 68
    iget-object v0, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mGroups:[Ljava/lang/String;

    array-length v0, v0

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

    .line 107
    iget-object p2, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const p3, 0x1090006

    const/4 v0, 0x0

    invoke-virtual {p2, p3, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    .line 109
    :cond_0
    move-object p2, p3

    check-cast p2, Landroid/widget/TextView;

    iget-object p4, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mGroups:[Ljava/lang/String;

    aget-object p1, p4, p1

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

.method public isSnapshotSelected(I)Z
    .locals 1

    .line 128
    iget v0, p0, Lnet/kdt/pojavlaunch/profiles/VersionListAdapter;->mSnapshotListPosition:I

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
