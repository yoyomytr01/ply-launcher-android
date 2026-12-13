.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

.field public final synthetic f$1:Landroidx/appcompat/app/AlertDialog;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Landroidx/appcompat/app/AlertDialog;Landroid/widget/EditText;Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;->f$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;->f$1:Landroidx/appcompat/app/AlertDialog;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;->f$3:Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;->f$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;->f$1:Landroidx/appcompat/app/AlertDialog;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda3;->f$3:Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;

    invoke-virtual {v0, v1, v2, v3, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->lambda$openSaveDialog$1$net-kdt-pojavlaunch-customcontrols-ControlLayout(Landroidx/appcompat/app/AlertDialog;Landroid/widget/EditText;Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;Landroid/content/DialogInterface;)V

    return-void
.end method
