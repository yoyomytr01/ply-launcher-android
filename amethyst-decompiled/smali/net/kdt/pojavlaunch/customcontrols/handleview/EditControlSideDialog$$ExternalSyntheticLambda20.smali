.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/interfaces/SimpleTextWatcher;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda20;->f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$$ExternalSyntheticLambda20;->f$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->lambda$setupRealTimeListeners$2$net-kdt-pojavlaunch-customcontrols-handleview-EditControlSideDialog(Landroid/text/Editable;)V

    return-void
.end method

.method public synthetic beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lnet/kdt/pojavlaunch/utils/interfaces/SimpleTextWatcher$-CC;->$default$beforeTextChanged(Lnet/kdt/pojavlaunch/utils/interfaces/SimpleTextWatcher;Ljava/lang/CharSequence;III)V

    return-void
.end method

.method public synthetic onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 0
    invoke-static {p0, p1, p2, p3, p4}, Lnet/kdt/pojavlaunch/utils/interfaces/SimpleTextWatcher$-CC;->$default$onTextChanged(Lnet/kdt/pojavlaunch/utils/interfaces/SimpleTextWatcher;Ljava/lang/CharSequence;III)V

    return-void
.end method
