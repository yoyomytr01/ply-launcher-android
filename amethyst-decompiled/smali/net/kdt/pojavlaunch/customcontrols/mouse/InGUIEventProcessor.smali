.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;
.super Ljava/lang/Object;
.source "InGUIEventProcessor.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;


# static fields
.field public static final FINGER_SCROLL_THRESHOLD:F

.field public static final FINGER_STILL_THRESHOLD:F


# instance fields
.field private mIsMouseDown:Z

.field private final mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

.field private final mSingleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

.field private mStartX:F

.field private mStartY:F

.field private mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

.field private final mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/high16 v0, 0x40c00000    # 6.0f

    .line 14
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    sput v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->FINGER_SCROLL_THRESHOLD:F

    const/high16 v0, 0x40a00000    # 5.0f

    .line 15
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    sput v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->FINGER_STILL_THRESHOLD:F

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mIsMouseDown:Z

    .line 22
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    sget v1, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->FINGER_SCROLL_THRESHOLD:F

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;-><init>(F)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    .line 25
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;-><init>(II)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mSingleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    return-void
.end method

.method private disableMouse()V
    .locals 1

    const/4 v0, 0x0

    .line 101
    invoke-static {v0, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    .line 102
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mIsMouseDown:Z

    return-void
.end method

.method private enableMouse()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 96
    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    .line 97
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mIsMouseDown:Z

    return-void
.end method

.method private hasGestureStarted()Z
    .locals 2

    .line 115
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mStartX:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1

    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mStartY:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private resetGesture()V
    .locals 1

    const/high16 v0, -0x40800000    # -1.0f

    .line 111
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mStartY:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mStartX:F

    return-void
.end method

.method private sendTouchCoordinates(FF)V
    .locals 1

    .line 92
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float p1, p1, v0

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float p2, p2, v0

    invoke-static {p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    return-void
.end method

.method private setGestureStart(Landroid/view/MotionEvent;)V
    .locals 2

    .line 106
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float v0, v0, v1

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mStartX:F

    .line 107
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float p1, p1, v0

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mStartY:F

    return-void
.end method

.method private touchpadDisplayed()Z
    .locals 1

    .line 84
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;->getDisplayState()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public cancelPendingActions()V
    .locals 1

    .line 120
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->resetScrollOvershoot()V

    .line 121
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->disableMouse()V

    return-void
.end method

.method public processTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 30
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mSingleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 32
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_9

    if-eq v1, v2, :cond_5

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    const/4 p1, 0x3

    if-eq v1, p1, :cond_5

    goto/16 :goto_1

    .line 45
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 46
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {v1, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->trackEvent(Landroid/view/MotionEvent;)I

    move-result v1

    if-eq v0, v2, :cond_2

    .line 47
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 62
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->getMotionVector()[F

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->performScroll([F)V

    goto/16 :goto_1

    .line 48
    :cond_2
    :goto_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->touchpadDisplayed()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 49
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->getMotionVector()[F

    move-result-object v0

    invoke-interface {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;->applyMotionVector([F)V

    goto/16 :goto_1

    .line 51
    :cond_3
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    .line 52
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    .line 53
    invoke-direct {p0, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->sendTouchCoordinates(FF)V

    .line 55
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mIsMouseDown:Z

    if-nez v0, :cond_b

    .line 56
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->hasGestureStarted()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->setGestureStart(Landroid/view/MotionEvent;)V

    .line 57
    :cond_4
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mStartX:F

    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mStartY:F

    sget v1, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->FINGER_STILL_THRESHOLD:F

    invoke-static {p1, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/LeftClickGesture;->isFingerStill(FFF)Z

    move-result p1

    if-nez p1, :cond_b

    .line 58
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->enableMouse()V

    goto :goto_1

    .line 67
    :cond_5
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->resetScrollOvershoot()V

    .line 68
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->cancelTracking()V

    .line 71
    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    if-eqz p1, :cond_6

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->touchpadDisplayed()Z

    move-result p1

    if-eqz p1, :cond_7

    :cond_6
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mIsMouseDown:Z

    if-nez p1, :cond_7

    if-eqz v0, :cond_7

    .line 72
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    const/4 v1, 0x0

    invoke-static {v1, p1, v0}, Lorg/lwjgl/glfw/CallbackBridge;->putMouseEventWithCoords(IFF)V

    .line 75
    :cond_7
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mIsMouseDown:Z

    if-eqz p1, :cond_8

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->disableMouse()V

    .line 76
    :cond_8
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->resetGesture()V

    goto :goto_1

    .line 34
    :cond_9
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->startTracking(Landroid/view/MotionEvent;)V

    .line 35
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->touchpadDisplayed()Z

    move-result v0

    if-nez v0, :cond_b

    .line 36
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->sendTouchCoordinates(FF)V

    .line 39
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    if-eqz v0, :cond_a

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->enableMouse()V

    goto :goto_1

    .line 40
    :cond_a
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->setGestureStart(Landroid/view/MotionEvent;)V

    :cond_b
    :goto_1
    return v2
.end method

.method public setAbstractTouchpad(Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    return-void
.end method
