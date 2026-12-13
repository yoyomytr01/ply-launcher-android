.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;

.field public final synthetic f$1:Ljava/util/concurrent/Future;

.field public final synthetic f$2:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

.field public final synthetic f$3:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;Ljava/util/concurrent/Future;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Future;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;->f$2:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;->f$3:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Future;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;->f$2:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask$$ExternalSyntheticLambda0;->f$3:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    invoke-virtual {v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$SearchApiTask;->lambda$run$0$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter$SearchApiTask(Ljava/util/concurrent/Future;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)V

    return-void
.end method
