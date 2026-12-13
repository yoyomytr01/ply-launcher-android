.class public final synthetic Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;

.field public final synthetic f$1:Landroid/content/DialogInterface$OnCancelListener;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;Landroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda0;->f$1:Landroid/content/DialogInterface$OnCancelListener;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog$$ExternalSyntheticLambda0;->f$1:Landroid/content/DialogInterface$OnCancelListener;

    invoke-virtual {v0, v1, p1}, Lnet/kdt/pojavlaunch/lifecycle/LifecycleAwareAlertDialog;->lambda$wrapDismissListener$0$net-kdt-pojavlaunch-lifecycle-LifecycleAwareAlertDialog(Landroid/content/DialogInterface$OnCancelListener;Landroid/content/DialogInterface;)V

    return-void
.end method
