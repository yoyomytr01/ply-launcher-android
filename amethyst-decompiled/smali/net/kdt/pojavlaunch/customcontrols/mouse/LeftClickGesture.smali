.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;
.super Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;
.source "LeftClickGesture.java"


# static fields
.field public static final FINGER_STILL_THRESHOLD:I


# instance fields
.field private mGestureEndX:F

.field private mGestureEndY:F

.field private mGestureStartX:F

.field private mGestureStartY:F

.field private mMouseActivated:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/high16 v0, 0x41100000    # 9.0f

    .line 15
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    float-to-int v0, v0

    sput v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->FINGER_STILL_THRESHOLD:I

    return-void
.end method

.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;-><init>(Landroid/os/Handler;)V

    return-void
.end method

.method public static isFingerStill(FFF)Z
    .locals 2

    .line 67
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    invoke-static {v0, v1, p0, p1}, Lnet/kdt/pojavlaunch/utils/MathUtils;->dist(FFFF)F

    move-result p0

    cmpg-float p0, p0, p2

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isFingerStill(FFFFF)Z
    .locals 0

    .line 76
    invoke-static {p2, p3, p0, p1}, Lnet/kdt/pojavlaunch/utils/MathUtils;->dist(FFFF)F

    move-result p0

    cmpg-float p0, p0, p4

    if-gtz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public checkAndTrigger()Z
    .locals 5

    .line 37
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureStartX:F

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureStartY:F

    iget v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureEndX:F

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureEndY:F

    sget v4, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->FINGER_STILL_THRESHOLD:I

    int-to-float v4, v4

    invoke-static {v0, v1, v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->isFingerStill(FFFFF)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 40
    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    .line 41
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mMouseActivated:Z

    :cond_0
    return v1
.end method

.method protected getGestureDelay()I
    .locals 1

    .line 32
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_LONGPRESS_TRIGGER:I

    return v0
.end method

.method public final inputEvent()V
    .locals 1

    .line 24
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->submit()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 25
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureEndX:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureStartX:F

    .line 26
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureEndY:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureStartY:F

    :cond_0
    return-void
.end method

.method public onGestureCancelled(Z)V
    .locals 0

    .line 49
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mMouseActivated:Z

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 50
    invoke-static {p1, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    .line 51
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mMouseActivated:Z

    :cond_0
    return-void
.end method

.method public setMotion(FF)V
    .locals 1

    .line 56
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureEndX:F

    add-float/2addr v0, p1

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureEndX:F

    .line 57
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureEndY:F

    add-float/2addr p1, p2

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->mGestureEndY:F

    return-void
.end method
