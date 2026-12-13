.class public Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "RTRecyclerViewAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private dialog:Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;

.field private mIsDeleting:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->mIsDeleting:Z

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->mIsDeleting:Z

    return p0
.end method


# virtual methods
.method public getIsEditing()Z
    .locals 1

    .line 75
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->mIsDeleting:Z

    return v0
.end method

.method public getItemCount()I
    .locals 2

    .line 54
    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getInstalledRuntimes()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getRuntimesToDownload()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public isDefaultRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;)Z
    .locals 1

    .line 58
    sget-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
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

    .line 29
    check-cast p1, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->onBindViewHolder(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;I)V
    .locals 4

    .line 43
    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getInstalledRuntimes()Ljava/util/List;

    move-result-object v0

    .line 44
    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getRuntimesToDownload()Ljava/util/List;

    move-result-object v1

    .line 45
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-le v2, p2, :cond_0

    .line 46
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/multirt/Runtime;

    invoke-virtual {p1, v0, p2}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->bindInstalledRuntime(Lnet/kdt/pojavlaunch/multirt/Runtime;I)V

    goto :goto_0

    .line 47
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    add-int/2addr v2, v3

    if-le v2, p2, :cond_1

    .line 48
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int v0, p2, v0

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;

    invoke-virtual {p1, v0, p2}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;->bindDownloadableRuntime(Lnet/kdt/pojavlaunch/NewJREUtil$ExternalRuntime;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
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

    .line 29
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;
    .locals 2

    .line 37
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d003e

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 38
    new-instance p2, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;

    invoke-direct {p2, p0, p1}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter$RTViewHolder;-><init>(Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setDefault(Lnet/kdt/pojavlaunch/multirt/Runtime;)V
    .locals 2

    .line 63
    iget-object p1, p1, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    sput-object p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    .line 64
    sget-object p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "defaultRuntime"

    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 65
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setDialog(Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->dialog:Lnet/kdt/pojavlaunch/multirt/MultiRTConfigDialog;

    return-void
.end method

.method public setIsEditing(Z)V
    .locals 0

    .line 70
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->mIsDeleting:Z

    .line 71
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/multirt/RTRecyclerViewAdapter;->notifyDataSetChanged()V

    return-void
.end method
