.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;
.super Ljava/lang/Object;
.source "InGameEventProcessor.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;


# instance fields
.field private mEventTransitioned:Z

.field private final mGestureHandler:Landroid/os/Handler;

.field private final mLeftClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;

.field private final mRightClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;

.field private final mSensitivity:D

.field private final mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;


# direct methods
.method public constructor <init>(D)V
    .locals 2

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mGestureHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    .line 15
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mEventTransitioned:Z

    .line 16
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;-><init>()V

    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    .line 17
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;

    invoke-direct {v1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mLeftClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;

    .line 18
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;

    invoke-direct {v1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mRightClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;

    .line 21
    iput-wide p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mSensitivity:D

    return-void
.end method

.method private cancelGestures(Z)V
    .locals 1

    const/4 v0, 0x1

    .line 70
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mEventTransitioned:Z

    .line 71
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mLeftClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->cancel(Z)V

    .line 72
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mRightClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->cancel(Z)V

    return-void
.end method

.method private checkGestures()V
    .locals 1

    .line 62
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mLeftClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->inputEvent()V

    .line 66
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mEventTransitioned:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mRightClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->inputEvent()V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancelPendingActions()V
    .locals 1

    const/4 v0, 0x1

    .line 58
    invoke-direct {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->cancelGestures(Z)V

    return-void
.end method

.method public processTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 26
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    const/4 p1, 0x3

    if-eq v0, p1, :cond_2

    goto :goto_0

    .line 34
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->trackEvent(Landroid/view/MotionEvent;)I

    .line 35
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->getMotionVector()[F

    move-result-object p1

    .line 36
    aget v0, p1, v1

    float-to-double v0, v0

    iget-wide v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mSensitivity:D

    mul-double v0, v0, v3

    double-to-float v0, v0

    .line 37
    aget p1, p1, v2

    float-to-double v5, p1

    mul-double v5, v5, v3

    double-to-float p1, v5

    .line 38
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mLeftClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;

    invoke-virtual {v1, v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->setMotion(FF)V

    .line 39
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mRightClickGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;

    invoke-virtual {v1, v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/RightClickGesture;->setMotion(FF)V

    .line 40
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    add-float/2addr v1, v0

    sput v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    .line 41
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    add-float/2addr v1, p1

    sput v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    .line 42
    sput v0, Lorg/lwjgl/glfw/CallbackBridge;->deltaX:F

    .line 43
    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->deltaY:F

    .line 44
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    invoke-static {p1, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    .line 45
    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    if-eqz p1, :cond_1

    goto :goto_0

    .line 46
    :cond_1
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->checkGestures()V

    goto :goto_0

    .line 50
    :cond_2
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->cancelTracking()V

    .line 51
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->cancelGestures(Z)V

    goto :goto_0

    .line 28
    :cond_3
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->startTracking(Landroid/view/MotionEvent;)V

    .line 29
    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    if-eqz p1, :cond_4

    goto :goto_0

    .line 30
    :cond_4
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->mEventTransitioned:Z

    .line 31
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;->checkGestures()V

    :goto_0
    return v2
.end method
