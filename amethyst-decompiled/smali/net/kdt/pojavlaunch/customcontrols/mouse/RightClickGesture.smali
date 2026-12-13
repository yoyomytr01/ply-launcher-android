.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;
.super Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;
.source "RightClickGesture.java"


# instance fields
.field private mGestureEnabled:Z

.field private mGestureEndX:F

.field private mGestureEndY:F

.field private mGestureStartX:F

.field private mGestureStartY:F

.field private mGestureValid:Z


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;-><init>(Landroid/os/Handler;)V

    const/4 p1, 0x1

    .line 10
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEnabled:Z

    .line 11
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureValid:Z

    return-void
.end method


# virtual methods
.method public checkAndTrigger()Z
    .locals 1

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureValid:Z

    const/4 v0, 0x1

    return v0
.end method

.method protected getGestureDelay()I
    .locals 1

    const/16 v0, 0x96

    return v0
.end method

.method public final inputEvent()V
    .locals 1

    .line 18
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEnabled:Z

    if-nez v0, :cond_0

    return-void

    .line 19
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->submit()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 20
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEndX:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureStartX:F

    .line 21
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEndY:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureStartY:F

    const/4 v0, 0x0

    .line 22
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEnabled:Z

    const/4 v0, 0x1

    .line 23
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureValid:Z

    :cond_1
    return-void
.end method

.method public onGestureCancelled(Z)V
    .locals 5

    const/4 v0, 0x1

    .line 50
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEnabled:Z

    .line 51
    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureValid:Z

    if-eqz v1, :cond_2

    if-eqz p1, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureStartX:F

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureStartY:F

    iget v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEndX:F

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEndY:F

    sget v4, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->FINGER_STILL_THRESHOLD:I

    int-to-float v4, v4

    invoke-static {p1, v1, v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->isFingerStill(FFFFF)Z

    move-result p1

    .line 53
    sget-object v1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Right click: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-nez p1, :cond_1

    return-void

    .line 55
    :cond_1
    invoke-static {v0, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    const/4 p1, 0x0

    .line 56
    invoke-static {v0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    :cond_2
    :goto_0
    return-void
.end method

.method public setMotion(FF)V
    .locals 2

    .line 28
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "set motion called"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 29
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEndX:F

    add-float/2addr v0, p1

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEndX:F

    .line 30
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEndY:F

    add-float/2addr p1, p2

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->mGestureEndY:F

    return-void
.end method
