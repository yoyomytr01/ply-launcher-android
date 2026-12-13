.class public final synthetic Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;

.field public final synthetic f$1:Ljava/util/concurrent/Future;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;Ljava/util/concurrent/Future;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask$$ExternalSyntheticLambda0;->f$1:Ljava/util/concurrent/Future;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->lambda$onFinished$0$net-kdt-pojavlaunch-fragments-FabriclikeInstallFragment$LoadLoaderVersionsTask(Ljava/util/concurrent/Future;)V

    return-void
.end method
