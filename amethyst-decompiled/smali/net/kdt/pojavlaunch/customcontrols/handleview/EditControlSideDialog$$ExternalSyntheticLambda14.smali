.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/interfaces/SimpleItemSelectedListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda14;->f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda14;->f$1:I

    return-void
.end method


# virtual methods
.method public final onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 7

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda14;->f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda14;->f$1:I

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-virtual/range {v0 .. v6}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->lambda$setupRealTimeListeners$13$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(ILandroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method public synthetic onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0

    .line 0
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/utils/interfaces/SimpleItemSelectedListener$-CC;->$default$onNothingSelected(Lnet/kdt/pojavlaunch/utils/interfaces/SimpleItemSelectedListener;Landroid/widget/AdapterView;)V

    return-void
.end method
