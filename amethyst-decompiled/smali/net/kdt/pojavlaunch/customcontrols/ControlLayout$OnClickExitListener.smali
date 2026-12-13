.class Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;
.super Ljava/lang/Object;
.source "ControlLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OnClickExitListener"
.end annotation


# instance fields
.field private final mDialog:Landroidx/appcompat/app/AlertDialog;

.field private final mEditText:Landroid/widget/EditText;

.field private final mListener:Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;

.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Landroidx/appcompat/app/AlertDialog;Landroid/widget/EditText;Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 493
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 494
    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mDialog:Landroidx/appcompat/app/AlertDialog;

    .line 495
    iput-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mEditText:Landroid/widget/EditText;

    .line 496
    iput-object p4, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mListener:Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 501
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 502
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 503
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mEditText:Landroid/widget/EditText;

    const v1, 0x7f1000bf

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 507
    :try_start_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mEditText:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->saveToDirectory(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 508
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const v3, 0x7f1000c9

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 509
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 510
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mListener:Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;->exitEditor()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 512
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$OnClickExitListener;->mListener:Lnet/kdt/pojavlaunch/customcontrols/EditorExitable;

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    invoke-static {p1, v1, v0}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    :cond_2
    :goto_0
    return-void
.end method
