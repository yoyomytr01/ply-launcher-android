.class Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;
.super Ljava/lang/Object;
.source "ControlHandleView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 32
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 4

    .line 35
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    move-result-object v0

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 40
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    move-result-object v2

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getX()F

    move-result v2

    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    move-result-object v3

    invoke-interface {v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setX(F)V

    .line 41
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    move-result-object v2

    invoke-interface {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v2

    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;)Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    move-result-object v3

    invoke-interface {v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->setY(F)V

    return v1

    .line 36
    :cond_1
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ControlHandleView;->hide()V

    return v1
.end method
