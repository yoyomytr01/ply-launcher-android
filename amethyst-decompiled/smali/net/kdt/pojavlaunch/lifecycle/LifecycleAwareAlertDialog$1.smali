.class Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$1;
.super Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;
.source "LifecycleAwareAlertDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->haltOnDialog(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$hasLifecycleEnded:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$waitLock:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Object;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$1;->val$hasLifecycleEnded:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$1;->val$waitLock:Ljava/lang/Object;

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;-><init>()V

    return-void
.end method


# virtual methods
.method protected dialogHidden(Z)V
    .locals 1

    .line 110
    iget-object v0, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$1;->val$hasLifecycleEnded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 111
    iget-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$1;->val$waitLock:Ljava/lang/Object;

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$1;->val$waitLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
