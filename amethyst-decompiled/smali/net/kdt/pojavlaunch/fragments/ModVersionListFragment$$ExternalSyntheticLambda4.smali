.class public final synthetic Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda4;->f$0:Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda4;->f$0:Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/fragments/ModVersionListFragment;->lambda$onDownloadFinished$2$net-kdt-pojavlaunch-fragments-ModVersionListFragment(Ljava/io/File;)V

    return-void
.end method
