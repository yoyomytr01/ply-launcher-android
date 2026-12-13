.class Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;
.super Ljava/lang/Object;
.source "ControlInterface.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectTouchEventBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private downRawX:F

.field private downRawY:F

.field private downX:F

.field private downY:F

.field private mCanTriggerLongClick:Z

.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 338
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 339
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->mCanTriggerLongClick:Z

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 346
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getModifiable()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 348
    invoke-virtual {p1, p2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return v1

    .line 355
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->mCanTriggerLongClick:Z

    if-eqz v0, :cond_1

    .line 357
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->onLongClick(Landroid/view/View;)Z

    .line 360
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eqz v0, :cond_5

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    goto/16 :goto_0

    .line 370
    :cond_2
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downRawX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x41000000    # 8.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downRawY:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v2

    if-lez v0, :cond_4

    :cond_3
    const/4 v0, 0x0

    .line 371
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->mCanTriggerLongClick:Z

    .line 372
    :cond_4
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->adaptPanelPosition()V

    .line 373
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 374
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downX:F

    sub-float/2addr v2, v3

    sget v3, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    sub-int/2addr v3, v4

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result v2

    .line 375
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downY:F

    sub-float/2addr p2, v3

    sget v3, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    sub-int/2addr v3, p1

    int-to-float p1, v3

    invoke-static {p2, v4, p1}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result p1

    .line 373
    invoke-interface {v0, v2, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->snapAndAlign(FF)V

    goto :goto_0

    .line 362
    :cond_5
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->mCanTriggerLongClick:Z

    .line 363
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downRawX:F

    .line 364
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downRawY:F

    .line 365
    iget p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downRawX:F

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v0

    sub-float/2addr p2, v0

    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downX:F

    .line 366
    iget p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downRawY:F

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result p1

    sub-float/2addr p2, p1

    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;->downY:F

    :goto_0
    return v1
.end method
