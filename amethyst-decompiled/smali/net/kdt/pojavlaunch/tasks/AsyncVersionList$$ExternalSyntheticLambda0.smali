.class public final synthetic Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;ZLnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;

    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;->f$2:Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$$ExternalSyntheticLambda0;->f$2:Lnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/tasks/AsyncVersionList;->lambda$getVersionList$0$net-kdt-pojavlaunch-tasks-AsyncVersionList(ZLnet/kdt/pojavlaunch/tasks/AsyncVersionList$VersionDoneListener;)V

    return-void
.end method
