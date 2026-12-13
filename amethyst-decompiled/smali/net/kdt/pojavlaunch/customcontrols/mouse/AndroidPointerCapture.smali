.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;
.super Ljava/lang/Object;
.source "AndroidPointerCapture.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;
.implements Landroid/view/View$OnCapturedPointerListener;
.implements Lnet/kdt/pojavlaunch/GrabListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# static fields
.field private static final TOUCHPAD_SCROLL_THRESHOLD:F = 1.0f


# instance fields
.field private mDeviceSupportsRelativeAxis:Z

.field private final mHostView:Landroid/view/View;

.field private mInputDeviceIdentifier:I

.field private final mMousePrescale:F

.field private final mPointerTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

.field private final mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

.field private final mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

.field private final mVector:[F


# direct methods
.method public static synthetic $r8$lambda$d-qivJ8A-IdKXioI5Eo0295CxYs(Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;Landroid/view/MotionEvent;)V
    .locals 0

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->processMousePos(Landroid/view/MotionEvent;)V

    return-void
.end method

.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;Landroid/view/View;)V
    .locals 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 30
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v1

    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mMousePrescale:F

    .line 31
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;-><init>()V

    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mPointerTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    .line 32
    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    invoke-direct {v2, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;-><init>(F)V

    iput-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    .line 33
    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->getMotionVector()[F

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    .line 39
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    .line 40
    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    .line 41
    invoke-static {p2, p0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;Landroid/view/View$OnCapturedPointerListener;)V

    .line 42
    invoke-virtual {p2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 43
    sget-object p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 44
    invoke-static {p0}, Lorg/lwjgl/glfw/CallbackBridge;->addGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method private checkSameDevice(Landroid/view/InputDevice;)V
    .locals 2

    .line 189
    invoke-virtual {p1}, Landroid/view/InputDevice;->getId()I

    move-result v0

    .line 190
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mInputDeviceIdentifier:I

    if-eq v1, v0, :cond_0

    .line 191
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->reinitializeDeviceSpecificProperties(Landroid/view/InputDevice;)V

    .line 192
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mInputDeviceIdentifier:I

    :cond_0
    return-void
.end method

.method private enableTouchpadIfNecessary()V
    .locals 2

    .line 52
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;->getDisplayState()Z

    move-result v0

    if-nez v0, :cond_0

    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;->enable(Z)V

    :cond_0
    return-void
.end method

.method private processAndSendMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 165
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->processMousePos(Landroid/view/MotionEvent;)V

    .line 167
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_3

    const/16 v2, 0x8

    if-eq v0, v2, :cond_2

    const/16 v2, 0xb

    if-eq v0, v2, :cond_1

    const/16 v1, 0xc

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 173
    :cond_0
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/MotionEvent;)I

    move-result p1

    invoke-static {p1, v2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sendMouseButtonUnconverted(IZ)Z

    move-result p1

    return p1

    .line 171
    :cond_1
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/MotionEvent;)I

    move-result p1

    invoke-static {p1, v1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sendMouseButtonUnconverted(IZ)Z

    move-result p1

    return p1

    :cond_2
    const/16 v0, 0xa

    .line 176
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/16 v2, 0x9

    .line 177
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    .line 175
    invoke-static {v0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendScroll(FF)V

    :cond_3
    return v1

    .line 181
    :cond_4
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mPointerTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->cancelTracking()V

    return v1
.end method

.method private processBatchEvents(Landroid/view/MotionEvent;IILjava/util/function/Consumer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/MotionEvent;",
            "II",
            "Ljava/util/function/Consumer<",
            "Landroid/view/MotionEvent;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 131
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 132
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    invoke-virtual {p1, p2, v1}, Landroid/view/MotionEvent;->getHistoricalAxisValue(II)F

    move-result v3

    aput v3, v2, v0

    .line 133
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    invoke-virtual {p1, p3, v1}, Landroid/view/MotionEvent;->getHistoricalAxisValue(II)F

    move-result v3

    const/4 v4, 0x1

    aput v3, v2, v4

    .line 135
    invoke-static {p4, p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Ljava/util/function/Consumer;Ljava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private processMousePos(Landroid/view/MotionEvent;)V
    .locals 5

    .line 140
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 141
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->enableTouchpadIfNecessary()V

    .line 144
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    aget v3, v0, v2

    iget v4, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mMousePrescale:F

    mul-float v3, v3, v4

    aput v3, v0, v2

    .line 145
    aget v2, v0, v1

    mul-float v2, v2, v4

    aput v2, v0, v1

    .line 146
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_0

    .line 147
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    invoke-interface {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;->applyMotionVector([F)V

    .line 148
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->resetScrollOvershoot()V

    goto :goto_0

    .line 150
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mScroller:Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->performScroll([F)V

    goto :goto_0

    .line 154
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    aget p1, p1, v2

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float p1, p1, v0

    .line 155
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    aget v0, v0, v1

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float v0, v0, v1

    .line 156
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    add-float/2addr v1, p1

    sput v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    .line 157
    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    add-float/2addr v1, v0

    sput v1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    .line 158
    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->deltaX:F

    .line 159
    sput v0, Lorg/lwjgl/glfw/CallbackBridge;->deltaY:F

    .line 160
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    invoke-static {p1, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    :goto_0
    return-void
.end method

.method private reinitializeDeviceSpecificProperties(Landroid/view/InputDevice;)V
    .locals 4

    .line 197
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mPointerTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->cancelTracking()V

    const/16 v0, 0x1b

    .line 198
    invoke-virtual {p1, v0}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/16 v3, 0x1c

    .line 199
    invoke-virtual {p1, v3}, Landroid/view/InputDevice;->getMotionRange(I)Landroid/view/InputDevice$MotionRange;

    move-result-object p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    .line 200
    :goto_2
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mDeviceSupportsRelativeAxis:Z

    return-void
.end method


# virtual methods
.method public detach()V
    .locals 2

    .line 213
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;Landroid/view/View$OnCapturedPointerListener;)V

    .line 214
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    return-void
.end method

.method public handleAutomaticCapture()V
    .locals 1

    .line 71
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    if-nez v0, :cond_0

    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    if-nez v0, :cond_0

    .line 73
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/view/View;)V

    return-void

    .line 76
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 77
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->enableTouchpadIfNecessary()V

    .line 79
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-nez v0, :cond_2

    .line 80
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    goto :goto_0

    .line 82
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;)V

    :goto_0
    return-void
.end method

.method public onCapturedPointer(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 88
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p1

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->checkSameDevice(Landroid/view/InputDevice;)V

    .line 95
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mDeviceSupportsRelativeAxis:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/16 p1, 0x1b

    const/16 v2, 0x1c

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    const/4 v2, 0x1

    .line 105
    :goto_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getSource()I

    move-result v3

    and-int/lit8 v3, v3, 0x4

    if-eqz v3, :cond_1

    .line 106
    new-instance v3, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;)V

    invoke-direct {p0, p2, p1, v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->processBatchEvents(Landroid/view/MotionEvent;IILjava/util/function/Consumer;)V

    .line 107
    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    invoke-virtual {p2, p1}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    aput p1, v3, v1

    .line 108
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mVector:[F

    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v1

    aput v1, p1, v0

    .line 109
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->processAndSendMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 112
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mPointerTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture$$ExternalSyntheticLambda6;

    invoke-direct {v2, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;)V

    invoke-direct {p0, p2, v1, v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->processBatchEvents(Landroid/view/MotionEvent;IILjava/util/function/Consumer;)V

    .line 115
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mPointerTracker:Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->trackEvent(Landroid/view/MotionEvent;)I

    .line 116
    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->processAndSendMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onGrabState(Z)V
    .locals 0

    .line 58
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->handleAutomaticCapture()V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 63
    const-string p2, "always_grab_mouse"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 64
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->enableTouchpadIfNecessary()V

    goto :goto_0

    .line 65
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mTouchpad:Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;->disable()V

    .line 66
    :goto_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->handleAutomaticCapture()V

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 205
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    if-nez v0, :cond_0

    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 209
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->isAndroid8OrHigher()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->mHostView:Landroid/view/View;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;)V

    :cond_1
    return-void
.end method
