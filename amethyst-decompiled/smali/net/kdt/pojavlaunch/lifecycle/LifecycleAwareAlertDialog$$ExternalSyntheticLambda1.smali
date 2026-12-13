.class public final synthetic Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Ljava/lang/Object;

.field public final synthetic f$2:Landroidx/lifecycle/Lifecycle;

.field public final synthetic f$3:Landroid/content/Context;

.field public final synthetic f$4:Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Object;Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$2:Landroidx/lifecycle/Lifecycle;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$3:Landroid/content/Context;

    iput-object p5, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$4:Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$2:Landroidx/lifecycle/Lifecycle;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$3:Landroid/content/Context;

    iget-object v4, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;->f$4:Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;

    invoke-static {v0, v1, v2, v3, v4}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->lambda$haltOnDialog$1(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Object;Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)V

    return-void
.end method
