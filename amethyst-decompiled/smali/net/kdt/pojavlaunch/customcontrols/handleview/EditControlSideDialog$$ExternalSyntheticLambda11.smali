.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/interfaces/SimpleSeekBarListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda11;->f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda11;->f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-virtual {v0, p1, p2, p3}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->lambda$setupRealTimeListeners$11$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/widget/SeekBar;IZ)V

    return-void
.end method

.method public synthetic onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/utils/interfaces/SimpleSeekBarListener$-CC;->$default$onStartTrackingTouch(Lnet/kdt/pojavlaunch/utils/interfaces/SimpleSeekBarListener;Landroid/widget/SeekBar;)V

    return-void
.end method

.method public synthetic onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 0
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/utils/interfaces/SimpleSeekBarListener$-CC;->$default$onStopTrackingTouch(Lnet/kdt/pojavlaunch/utils/interfaces/SimpleSeekBarListener;Landroid/widget/SeekBar;)V

    return-void
.end method
