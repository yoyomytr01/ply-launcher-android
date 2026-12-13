.class Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;
.super Ljava/lang/Object;
.source "ModItemAdapter.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SearchApiTask"
.end annotation


# instance fields
.field private final mPreviousResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

.field private final mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;


# direct methods
.method private constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 351
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 352
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    .line 353
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->mPreviousResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    return-void
.end method

.method synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$1;)V
    .locals 0

    .line 347
    invoke-direct {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter$SearchApiTask(Ljava/util/concurrent/Future;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)V
    .locals 2

    .line 369
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 370
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$802(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Ljava/util/concurrent/Future;)Ljava/util/concurrent/Future;

    const/4 p1, 0x1

    if-nez p2, :cond_1

    .line 372
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$900(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;->onSearchError(I)V

    goto :goto_0

    .line 373
    :cond_1
    array-length v0, p2

    if-nez v0, :cond_3

    .line 374
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->mPreviousResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    if-eqz v0, :cond_2

    .line 375
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {p2, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$1002(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Z)Z

    .line 376
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$700(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object p2

    array-length p2, p2

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->notifyItemChanged(I)V

    .line 377
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$900(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;

    move-result-object p1

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;->onSearchFinished()V

    return-void

    .line 380
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$900(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;

    move-result-object v0

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;->onSearchError(I)V

    goto :goto_0

    .line 382
    :cond_3
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$900(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;

    move-result-object v0

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchResultCallback;->onSearchFinished()V

    .line 384
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0, p3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$1102(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    if-nez p2, :cond_4

    .line 386
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$1200()[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object p2

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$702(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 387
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->notifyDataSetChanged()V

    return-void

    .line 390
    :cond_4
    iget-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->mPreviousResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    if-eqz p3, :cond_5

    .line 391
    iget-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {p3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$700(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object p3

    array-length p3, p3

    .line 392
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$702(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 393
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-virtual {p2, p3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->notifyItemChanged(I)V

    .line 394
    iget-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    add-int/2addr p3, p1

    invoke-static {p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$700(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object p1

    array-length p1, p1

    invoke-virtual {p2, p3, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->notifyItemRangeInserted(II)V

    goto :goto_1

    .line 396
    :cond_5
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$702(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 397
    iget-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->notifyDataSetChanged()V

    :goto_1
    return-void
.end method

.method public run(Ljava/util/concurrent/Future;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;)V"
        }
    .end annotation

    .line 359
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$600(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->mSearchFilters:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->mPreviousResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    invoke-interface {v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;->searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 360
    iget-object v1, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;->results:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 361
    array-length v2, v1

    if-eqz v2, :cond_1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->mPreviousResult:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    if-eqz v2, :cond_1

    .line 362
    array-length v2, v1

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$700(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object v3

    array-length v3, v3

    add-int/2addr v2, v3

    new-array v2, v2, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 363
    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$700(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object v3

    iget-object v4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$700(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object v4

    array-length v4, v4

    const/4 v5, 0x0

    invoke-static {v3, v5, v2, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 364
    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->this$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;->access$700(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter;)[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    move-result-object v3

    array-length v3, v3

    array-length v4, v1

    invoke-static {v1, v5, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v2

    .line 368
    :cond_1
    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p1, v1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;Ljava/util/concurrent/Future;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)V

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
