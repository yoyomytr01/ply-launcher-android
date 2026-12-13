.class Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;
.super Ljava/lang/Object;
.source "JavaGUILauncherActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field prevX:F

.field prevY:F

.field final synthetic this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 98
    iput-object p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 99
    iput p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->prevX:F

    iput p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->prevY:F

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    .line 106
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 108
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 109
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 112
    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-static {v2}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->access$000(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/ImageView;->getX()F

    move-result v2

    .line 113
    iget-object v3, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-static {v3}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->access$000(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v3}, Landroid/widget/ImageView;->getY()F

    move-result v3

    .line 115
    iget-object v4, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-static {v4}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->access$100(Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;)Landroid/view/GestureDetector;

    move-result-object v4

    invoke-virtual {v4, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 116
    iget-object p1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-virtual {p1, v2, v3}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->sendScaledMousePosition(FF)V

    const/16 p1, 0x400

    .line 117
    invoke-static {p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendMousePress(I)V

    goto :goto_0

    :cond_0
    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    .line 120
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-float p1, p1

    add-float/2addr v2, v0

    iget p2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->prevX:F

    sub-float/2addr v2, p2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 121
    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-float v2, v2

    add-float/2addr v3, v1

    iget v4, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->prevY:F

    sub-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    .line 122
    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-virtual {v2, p1, p2}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->placeMouseAt(FF)V

    .line 123
    iget-object v2, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->this$0:Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;

    invoke-virtual {v2, p1, p2}, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity;->sendScaledMousePosition(FF)V

    .line 127
    :cond_1
    :goto_0
    iput v1, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->prevY:F

    .line 128
    iput v0, p0, Lnet/kdt/pojavlaunch/JavaGUILauncherActivity$1;->prevX:F

    const/4 p1, 0x1

    return p1
.end method
