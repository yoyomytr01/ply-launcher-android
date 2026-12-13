.class Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;
.super Ljava/lang/Object;
.source "EditControlSideDialog.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 43
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 46
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    iget-boolean p1, p1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    if-eqz p1, :cond_0

    return-void

    .line 48
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    const/4 p6, 0x1

    iput-boolean p6, p1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    .line 49
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)Landroid/widget/EditText;

    move-result-object p7

    invoke-virtual {p7}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p7

    invoke-virtual {p7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p7

    invoke-static {p1, p7}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->access$100(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    if-ltz p1, :cond_1

    sub-int p1, p4, p1

    .line 51
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-le p1, p6, :cond_1

    .line 52
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)Landroid/widget/EditText;

    move-result-object p1

    sub-int/2addr p4, p2

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 54
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->access$200(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->access$100(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;Ljava/lang/String;)F

    move-result p1

    float-to-int p1, p1

    if-ltz p1, :cond_2

    sub-int p1, p5, p1

    .line 55
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    if-le p1, p6, :cond_2

    .line 56
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->access$200(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)Landroid/widget/EditText;

    move-result-object p1

    sub-int/2addr p5, p3

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 59
    :cond_2
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;

    const/4 p2, 0x0

    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->internalChanges:Z

    return-void
.end method
