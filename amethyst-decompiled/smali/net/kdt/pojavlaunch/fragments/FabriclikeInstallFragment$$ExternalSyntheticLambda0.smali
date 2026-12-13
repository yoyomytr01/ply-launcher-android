.class public final synthetic Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

.field public final synthetic f$1:Ljava/lang/Exception;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/lang/Exception;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Exception;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Exception;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->lambda$onDownloadError$2$net-kdt-pojavlaunch-fragments-FabriclikeInstallFragment(Ljava/lang/Exception;)V

    return-void
.end method
