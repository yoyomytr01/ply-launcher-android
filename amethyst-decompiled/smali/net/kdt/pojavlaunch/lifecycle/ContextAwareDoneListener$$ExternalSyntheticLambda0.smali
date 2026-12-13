.class public final synthetic Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/lifecycle/ContextAwareDoneListener;->lambda$onDownloadDone$0$net-kdt-pojavlaunch-lifecycle-ContextAwareDoneListener()V

    return-void
.end method
