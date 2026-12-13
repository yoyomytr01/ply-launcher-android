.class public abstract Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;
.super Ljava/lang/Object;
.source "LifecycleAwareAlertDialog.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleEventObserver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;
    }
.end annotation


# instance fields
.field private mDialog:Landroidx/appcompat/app/AlertDialog;

.field private mLifecycle:Landroidx/lifecycle/Lifecycle;

.field private mLifecycleEnded:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mLifecycleEnded:Z

    return-void
.end method

.method public static haltOnDialog(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 103
    new-instance v6, Ljava/lang/Object;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    .line 104
    new-instance v7, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {v7, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 106
    new-instance v8, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;

    move-object v0, v8

    move-object v1, v7

    move-object v2, v6

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Object;Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)V

    .line 116
    monitor-enter v6

    .line 117
    :try_start_0
    invoke-static {v8}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 121
    invoke-virtual {v6}, Ljava/lang/Object;->wait()V

    .line 122
    monitor-exit v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0

    :catchall_0
    move-exception p0

    .line 122
    :try_start_1
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static synthetic lambda$haltOnDialog$1(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Object;Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)V
    .locals 1

    .line 107
    new-instance v0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$1;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/lang/Object;)V

    .line 114
    invoke-virtual {v0, p2, p3, p4}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->show(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)V

    return-void
.end method


# virtual methods
.method protected abstract dialogHidden(Z)V
.end method

.method protected dispatchDialogHidden()V
    .locals 1

    .line 57
    new-instance v0, Ljava/lang/Exception;

    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 58
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mLifecycleEnded:Z

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->dialogHidden(Z)V

    .line 59
    iget-object v0, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mLifecycle:Landroidx/lifecycle/Lifecycle;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    return-void
.end method

.method synthetic lambda$wrapDismissListener$0$net-kdt-pojavlaunch-lifecycle-LifecycleAwareAlertDialog(Landroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface;)V
    .locals 0

    .line 77
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->dispatchDialogHidden()V

    if-eqz p1, :cond_0

    .line 78
    invoke-interface {p1, p2}, Landroid/content/DialogInterface$OnCancelListener;->onCancel(Landroid/content/DialogInterface;)V

    :cond_0
    return-void
.end method

.method public onStateChanged(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 0

    .line 63
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;

    invoke-virtual {p2, p1}, Landroidx/lifecycle/Lifecycle$Event;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 64
    iget-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    const/4 p1, 0x1

    .line 65
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mLifecycleEnded:Z

    :cond_0
    return-void
.end method

.method public show(Landroidx/lifecycle/Lifecycle;Landroid/content/Context;Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;)V
    .locals 1

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mLifecycleEnded:Z

    .line 35
    iput-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mLifecycle:Landroidx/lifecycle/Lifecycle;

    .line 36
    invoke-virtual {p1}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object p1

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle$State;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 37
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mLifecycleEnded:Z

    .line 38
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->dialogHidden(Z)V

    return-void

    .line 41
    :cond_0
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x0

    .line 43
    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->wrapDismissListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/content/DialogInterface$OnDismissListener;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 44
    invoke-interface {p3, p0, p1}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$DialogCreator;->createDialog(Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;Landroidx/appcompat/app/AlertDialog$Builder;)V

    .line 45
    iget-object p2, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mLifecycle:Landroidx/lifecycle/Lifecycle;

    invoke-virtual {p2, p0}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 46
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    iput-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->mDialog:Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public wrapDismissListener(Landroid/content/DialogInterface$OnCancelListener;)Landroid/content/DialogInterface$OnDismissListener;
    .locals 1

    .line 76
    new-instance v0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;Landroid/content/DialogInterface$OnCancelListener;)V

    return-object v0
.end method
