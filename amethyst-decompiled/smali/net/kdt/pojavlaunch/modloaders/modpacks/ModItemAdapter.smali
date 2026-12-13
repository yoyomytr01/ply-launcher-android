.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ModItemAdapter.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$LoadingViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;",
        "Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;"
    }
.end annotation


# static fields
.field private static final MOD_ITEMS_EMPTY:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

.field private static final VIEW_TYPE_LOADING:I = 0x1

.field private static final VIEW_TYPE_MOD_ITEM:I


# instance fields
.field private final mCornerDimensionCache:F

.field private mCurrentResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

.field private final mIconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

.field private mLastPage:Z

.field private final mLoadingAdapter:Lcom/kdt/SimpleArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/kdt/SimpleArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mModItems:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

.field private final mModpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

.field private mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

.field private final mSearchResultCallback:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;

.field private mTaskInProgress:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private mTasksRunning:Z

.field private final mViewHolderSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 43
    new-array v0, v0, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    sput-object v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->MOD_ITEMS_EMPTY:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    return-void
.end method

.method public constructor <init>(Landroid/content/res/Resources;Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;)V
    .locals 2

    .line 66
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 48
    new-instance v0, Lcom/kdt/SimpleArrayAdapter;

    const-string v1, "Loading"

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/kdt/SimpleArrayAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mLoadingAdapter:Lcom/kdt/SimpleArrayAdapter;

    .line 50
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->newSetFromMap(Ljava/util/Map;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mViewHolderSet:Ljava/util/Set;

    .line 51
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mIconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    const v0, 0x7f070079

    .line 67
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p1

    const/high16 v0, 0x437a0000    # 250.0f

    div-float/2addr p1, v0

    iput p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mCornerDimensionCache:F

    .line 68
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    const/4 p1, 0x0

    .line 69
    new-array p1, p1, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModItems:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 70
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mSearchResultCallback:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;

    return-void
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Ljava/util/Set;
    .locals 0

    .line 42
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mViewHolderSet:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$1002(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Z)Z
    .locals 0

    .line 42
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mLastPage:Z

    return p1
.end method

.method static synthetic access$1102(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
    .locals 0

    .line 42
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mCurrentResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    return-object p1
.end method

.method static synthetic access$1200()[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;
    .locals 1

    .line 42
    sget-object v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->MOD_ITEMS_EMPTY:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    return-object v0
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;
    .locals 0

    .line 42
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mIconCache:Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;

    return-object p0
.end method

.method static synthetic access$300(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lcom/kdt/SimpleArrayAdapter;
    .locals 0

    .line 42
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mLoadingAdapter:Lcom/kdt/SimpleArrayAdapter;

    return-object p0
.end method

.method static synthetic access$400(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Z
    .locals 0

    .line 42
    iget-boolean p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mTasksRunning:Z

    return p0
.end method

.method static synthetic access$500(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)F
    .locals 0

    .line 42
    iget p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mCornerDimensionCache:F

    return p0
.end method

.method static synthetic access$600(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;
    .locals 0

    .line 42
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModpackApi:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    return-object p0
.end method

.method static synthetic access$700(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;
    .locals 0

    .line 42
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModItems:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    return-object p0
.end method

.method static synthetic access$702(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;
    .locals 0

    .line 42
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModItems:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    return-object p1
.end method

.method static synthetic access$802(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Ljava/util/concurrent/Future;)Ljava/util/concurrent/Future;
    .locals 0

    .line 42
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mTaskInProgress:Ljava/util/concurrent/Future;

    return-object p1
.end method

.method static synthetic access$900(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;
    .locals 0

    .line 42
    iget-object p0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mSearchResultCallback:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;

    return-object p0
.end method

.method private loadMoreResults()V
    .locals 5

    .line 124
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mTaskInProgress:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_0

    return-void

    .line 125
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;

    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mCurrentResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    const/4 v4, 0x0

    invoke-direct {v1, p0, v2, v3, v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$1;)V

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;)V

    sget-object v1, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 126
    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->startOnExecutor(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mTaskInProgress:Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 2

    .line 119
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mLastPage:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModItems:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    array-length v0, v0

    add-int/lit8 v0, v0, 0x1

    return v0

    .line 119
    :cond_1
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModItems:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    array-length v0, v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 131
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModItems:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$onUpdateTaskCount$0$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter(I)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 138
    :goto_0
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mTasksRunning:Z

    .line 139
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mViewHolderSet:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;

    .line 140
    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->access$1300(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 1

    .line 105
    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->getItemViewType(I)I

    move-result v0

    if-eqz v0, :cond_1

    const/4 p1, 0x1

    if-ne v0, p1, :cond_0

    .line 110
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->loadMoreResults()V

    goto :goto_0

    .line 113
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unimplemented view type!"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 107
    :cond_1
    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mModItems:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    aget-object p2, v0, p2

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->setStateLimited(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)V

    :goto_0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 3

    .line 87
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    const/4 v2, 0x1

    if-ne p2, v2, :cond_0

    const p2, 0x7f0d0061

    .line 96
    invoke-virtual {v0, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 97
    new-instance p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$LoadingViewHolder;

    invoke-direct {p2, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$LoadingViewHolder;-><init>(Landroid/view/View;)V

    return-object p2

    .line 99
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "Unimplemented view type!"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    const p2, 0x7f0d0063

    .line 92
    invoke-virtual {v0, p2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 93
    new-instance p2, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public onUpdateTaskCount(I)V
    .locals 1

    .line 137
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;I)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public performSearchQuery(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;)V
    .locals 3

    .line 74
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mTaskInProgress:Ljava/util/concurrent/Future;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    .line 75
    invoke-interface {v0, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 76
    iput-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mTaskInProgress:Ljava/util/concurrent/Future;

    .line 78
    :cond_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    const/4 p1, 0x0

    .line 79
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mLastPage:Z

    .line 80
    new-instance p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;

    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    invoke-direct {v0, p0, v2, v1, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$1;)V

    invoke-direct {p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;)V

    sget-object v0, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    .line 81
    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture;->startOnExecutor(Ljava/util/concurrent/ExecutorService;)Ljava/util/concurrent/Future;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->mTaskInProgress:Ljava/util/concurrent/Future;

    return-void
.end method
