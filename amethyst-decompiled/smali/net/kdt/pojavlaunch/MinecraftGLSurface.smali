.class public Lnet/kdt/pojavlaunch/MinecraftGLSurface;
.super Landroid/view/View;
.source "MinecraftGLSurface.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/GrabListener;
.implements Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepadEnableHandler;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;
    }
.end annotation


# static fields
.field protected static motionListener:Landroid/view/View$OnGenericMotionListener; = null

.field public static sdlEnabled:Z = false


# instance fields
.field TAG:Ljava/lang/String;

.field private mCurrentTouchProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;

.field private mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

.field private final mInGUIProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;

.field private final mIngameProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;

.field private final mInputManager:Lfr/spse/gamepad_remapper/RemapperManager;

.field private mLastGrabState:Z

.field mNativeSurface:Landroid/view/Surface;

.field private mPointerCapture:Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;

.field private final mSensitivityFactor:D

.field mSurface:Landroid/view/View;

.field mSurfaceReadyListener:Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;

.field final mSurfaceReadyListenerLock:Ljava/lang/Object;

.field useSurfaceView:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 114
    new-instance v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda10;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->motionListener:Landroid/view/View$OnGenericMotionListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 100
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    .line 104
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 64
    new-instance p1, Lfr/spse/gamepad_remapper/RemapperManager;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object p2

    new-instance v0, Lfr/spse/gamepad_remapper/RemapperView$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;-><init>(Lfr/spse/gamepad_remapper/RemapperView$Listener;)V

    const/4 v2, 0x1

    .line 65
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapA(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 66
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapB(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 67
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapX(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 68
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapY(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 70
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftJoystick(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 71
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightJoystick(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 72
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapStart(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 73
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapSelect(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 74
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftShoulder(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 75
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightShoulder(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 76
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapLeftTrigger(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 77
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapRightTrigger(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    .line 78
    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->remapDpad(Z)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    move-result-object v0

    invoke-direct {p1, p2, v0}, Lfr/spse/gamepad_remapper/RemapperManager;-><init>(Landroid/content/Context;Lfr/spse/gamepad_remapper/RemapperView$Builder;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mInputManager:Lfr/spse/gamepad_remapper/RemapperManager;

    .line 81
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools;->getDisplayMetrics(Landroid/app/Activity;)Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p1, p1

    const/high16 p2, 0x44870000    # 1080.0f

    div-float/2addr p2, p1

    float-to-double p1, p2

    const-wide v3, 0x3ff6666666666666L    # 1.4

    mul-double p1, p1, v3

    iput-wide p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSensitivityFactor:D

    .line 84
    iput-object v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListener:Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;

    .line 85
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListenerLock:Ljava/lang/Object;

    .line 89
    const-string v0, "MinecraftGLSurface"

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->TAG:Ljava/lang/String;

    .line 91
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;

    invoke-direct {v0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;-><init>(D)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mIngameProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;

    .line 92
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mInGUIProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;

    .line 93
    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mCurrentTouchProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;

    const/4 p1, 0x0

    .line 95
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mLastGrabState:Z

    .line 97
    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_USE_ALTERNATE_SURFACE:Z

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->useSurfaceView:Z

    .line 105
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->setFocusable(Z)V

    .line 106
    invoke-static {p0}, Lorg/lwjgl/glfw/CallbackBridge;->setDirectGamepadEnableHandler(Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepadEnableHandler;)V

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Landroid/view/Surface;)V
    .locals 0

    .line 60
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->realStart(Landroid/view/Surface;)V

    return-void
.end method

.method static synthetic access$100(Landroid/content/Context;Landroid/view/Surface;Landroid/view/ViewGroup;)V
    .locals 0

    .line 60
    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->setupSDL(Landroid/content/Context;Landroid/view/Surface;Landroid/view/ViewGroup;)V

    return-void
.end method

.method private createGamepad(Landroid/view/View;Landroid/view/InputDevice;)V
    .locals 3

    .line 277
    sget-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadDirectInput:Z

    if-eqz v0, :cond_0

    .line 278
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepad;

    invoke-direct {p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepad;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

    goto :goto_0

    .line 279
    :cond_0
    sget-boolean v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-nez v0, :cond_1

    .line 280
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/DefaultDataProvider;->INSTANCE:Lnet/kdt/pojavlaunch/customcontrols/gamepad/DefaultDataProvider;

    const/4 v2, 0x1

    invoke-direct {v0, p1, p2, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;-><init>(Landroid/view/View;Landroid/view/InputDevice;Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;Z)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$static$0(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method private pickEventProcessor(Z)Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;
    .locals 0

    if-eqz p1, :cond_0

    .line 520
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mIngameProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mInGUIProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;

    :goto_0
    return-object p1
.end method

.method private realStart(Landroid/view/Surface;)V
    .locals 6

    const/4 v0, 0x1

    .line 481
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->refreshSize(Z)V

    .line 483
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    .line 485
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/Display;)Landroid/view/Display$Mode;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/Display$Mode;)[F

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/high16 v3, 0x42f00000    # 120.0f

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    aget v5, v0, v4

    .line 486
    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 488
    :cond_0
    invoke-static {p1, v3, v2, v2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/Surface;FII)V

    .line 492
    :cond_1
    const-string v0, "fullscreen"

    const-string v1, "off"

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "overrideWidth"

    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "overrideHeight"

    invoke-static {v1, v0}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 495
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->save()V

    .line 496
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->getMcScale()I

    .line 498
    invoke-static {p1}, Lnet/kdt/pojavlaunch/utils/JREUtils;->setupBridgeWindow(Ljava/lang/Object;)V

    .line 500
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda4;-><init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;)V

    const-string v1, "JVM Main thread"

    invoke-direct {p1, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 511
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static sendMouseButtonUnconverted(IZ)Z
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/16 v2, -0x100

    if-eq p0, v1, :cond_3

    const/4 v3, 0x2

    if-eq p0, v3, :cond_2

    const/4 v4, 0x4

    if-eq p0, v4, :cond_4

    const/16 v3, 0x8

    if-eq p0, v3, :cond_1

    const/16 v3, 0x10

    if-eq p0, v3, :cond_0

    const/16 v3, -0x100

    goto :goto_0

    :cond_0
    const/4 v3, 0x4

    goto :goto_0

    :cond_1
    const/4 v3, 0x3

    goto :goto_0

    :cond_2
    const/4 v3, 0x1

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    :cond_4
    :goto_0
    if-ne v3, v2, :cond_5

    return v0

    .line 430
    :cond_5
    invoke-static {v3, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    return v1
.end method

.method private setUpPointerCapture(Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;)V
    .locals 1

    .line 111
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mPointerCapture:Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->detach()V

    .line 112
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;

    invoke-direct {v0, p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;Landroid/view/View;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mPointerCapture:Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;

    return-void
.end method

.method private static setupSDL(Landroid/content/Context;Landroid/view/Surface;Landroid/view/ViewGroup;)V
    .locals 2

    .line 116
    new-instance v0, Lorg/libsdl/app/SDLSurface;

    invoke-direct {v0, p0}, Lorg/libsdl/app/SDLSurface;-><init>(Landroid/content/Context;)V

    .line 117
    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getMotionListener()Lorg/libsdl/app/SDLGenericMotionListener_API14;

    move-result-object v1

    sput-object v1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->motionListener:Landroid/view/View$OnGenericMotionListener;

    .line 120
    invoke-static {}, Lorg/libsdl/app/SDL;->initialize()V

    .line 121
    check-cast p0, Lnet/kdt/pojavlaunch/MainActivity;

    invoke-static {p0}, Lorg/libsdl/app/SDL;->setContext(Landroid/app/Activity;)V

    .line 122
    invoke-static {v0, p2, p1}, Lorg/libsdl/app/SDLActivity;->externalInitialize(Lorg/libsdl/app/SDLSurface;Landroid/view/ViewGroup;Landroid/view/Surface;)V

    return-void
.end method

.method private updateGrabState(Z)V
    .locals 2

    .line 524
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->pickEventProcessor(Z)Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;

    move-result-object v0

    .line 525
    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mLastGrabState:Z

    if-ne v1, p1, :cond_0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mCurrentTouchProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;

    if-eq v1, v0, :cond_1

    .line 526
    :cond_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mCurrentTouchProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;

    invoke-interface {v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;->cancelPendingActions()V

    .line 527
    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mCurrentTouchProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;

    .line 528
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mLastGrabState:Z

    :cond_1
    return-void
.end method


# virtual methods
.method public dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 290
    sget-boolean v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz v0, :cond_0

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGamepadEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 291
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 292
    sget-object v1, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda8;-><init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Landroid/view/MotionEvent;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 301
    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    .line 304
    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGamepadEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 305
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

    if-nez v0, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    invoke-direct {p0, p0, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->createGamepad(Landroid/view/View;Landroid/view/InputDevice;)V

    .line 307
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mInputManager:Lfr/spse/gamepad_remapper/RemapperManager;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

    invoke-virtual {v0, v2, p1, v3}, Lfr/spse/gamepad_remapper/RemapperManager;->handleMotionEventInput(Landroid/content/Context;Landroid/view/MotionEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z

    return v1

    :cond_2
    const/4 v0, 0x0

    const/4 v2, 0x0

    .line 311
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v3

    const/4 v4, 0x2

    const/4 v5, -0x1

    if-ge v2, v3, :cond_3

    .line 312
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v3

    const/4 v6, 0x3

    if-eq v3, v6, :cond_4

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v3

    if-eq v3, v4, :cond_4

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, -0x1

    :cond_4
    if-ne v2, v5, :cond_5

    return v0

    .line 320
    :cond_5
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v3

    invoke-direct {p0, v3}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->updateGrabState(Z)V

    .line 321
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v3

    if-eq v3, v4, :cond_9

    const/4 v4, 0x7

    if-eq v3, v4, :cond_9

    const/16 v2, 0x8

    if-eq v3, v2, :cond_8

    const/16 v2, 0xb

    if-eq v3, v2, :cond_7

    const/16 v1, 0xc

    if-eq v3, v1, :cond_6

    return v0

    .line 334
    :cond_6
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/MotionEvent;)I

    move-result p1

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sendMouseButtonUnconverted(IZ)Z

    move-result p1

    return p1

    .line 332
    :cond_7
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/MotionEvent;)I

    move-result p1

    invoke-static {p1, v1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sendMouseButtonUnconverted(IZ)Z

    move-result p1

    return p1

    :cond_8
    const/16 v0, 0xa

    .line 329
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result v0

    const/16 v2, 0x9

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    invoke-static {v0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendScroll(FF)V

    return v1

    .line 324
    :cond_9
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    sget v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float v0, v0, v3

    sput v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    .line 325
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float p1, p1, v0

    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    .line 326
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    invoke-static {p1, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    return v1
.end method

.method synthetic lambda$dispatchGenericMotionEvent$1$net-kdt-pojavlaunch-MinecraftGLSurface(Landroid/view/MotionEvent;)V
    .locals 1

    .line 294
    :try_start_0
    sget-object v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->motionListener:Landroid/view/View$OnGenericMotionListener;

    invoke-interface {v0, p0, p1}, Landroid/view/View$OnGenericMotionListener;->onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z

    .line 295
    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 297
    :catchall_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->TAG:Ljava/lang/String;

    const-string v0, "SDL failed to send motionevent!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method synthetic lambda$onDirectGamepadEnabled$5$net-kdt-pojavlaunch-MinecraftGLSurface()V
    .locals 2

    .line 535
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

    if-eqz v0, :cond_0

    instance-of v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    if-eqz v1, :cond_0

    .line 536
    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->removeSelf()V

    :cond_0
    const/4 v0, 0x0

    .line 539
    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

    return-void
.end method

.method synthetic lambda$onGrabState$4$net-kdt-pojavlaunch-MinecraftGLSurface(Z)V
    .locals 0

    .line 516
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->updateGrabState(Z)V

    return-void
.end method

.method synthetic lambda$processKeyEvent$2$net-kdt-pojavlaunch-MinecraftGLSurface(ILandroid/view/KeyEvent;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 384
    :try_start_0
    invoke-static {p0, p1, p2, v0}, Lorg/libsdl/app/SDLActivity;->handleKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;Landroid/view/inputmethod/InputConnection;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 386
    :catchall_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->TAG:Ljava/lang/String;

    const-string p2, "SDL failed to send keyevent!"

    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method synthetic lambda$realStart$3$net-kdt-pojavlaunch-MinecraftGLSurface()V
    .locals 3

    .line 503
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListenerLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 504
    :try_start_1
    iget-object v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListener:Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;

    if-nez v1, :cond_0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListenerLock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    .line 505
    :cond_0
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 507
    :try_start_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListener:Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;->isReady()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 505
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    .line 509
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Lnet/kdt/pojavlaunch/Tools;->showError(Landroid/content/Context;Ljava/lang/Throwable;Z)V

    :goto_0
    return-void
.end method

.method public onDirectGamepadEnabled()V
    .locals 1

    .line 534
    new-instance v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda5;-><init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onGrabState(Z)V
    .locals 1

    .line 516
    new-instance v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda9;-><init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Z)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 246
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getModifiable()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    .line 249
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v3, 0x1

    if-ge v0, v2, :cond_5

    .line 250
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v2

    const/4 v4, 0x3

    if-ne v2, v4, :cond_2

    .line 252
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->isAndroid8OrHigher()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mPointerCapture:Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;

    if-eqz v2, :cond_3

    .line 255
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    if-nez v0, :cond_1

    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    if-nez v0, :cond_1

    .line 259
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->dispatchGenericMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    xor-int/2addr p1, v3

    return p1

    .line 261
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mPointerCapture:Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->handleAutomaticCapture()V

    return v3

    :cond_2
    const/4 v4, 0x2

    if-eq v2, v4, :cond_3

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 267
    :cond_3
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v2

    if-eqz v2, :cond_4

    return v1

    .line 268
    :cond_4
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float v1, v1, v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float p1, p1, v0

    invoke-static {v1, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    return v3

    .line 271
    :cond_5
    invoke-static {p1, p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->processTouchEvent(Landroid/view/MotionEvent;Landroid/view/View;)V

    .line 272
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mIngameProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGameEventProcessor;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mInGUIProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;

    if-nez v0, :cond_6

    goto :goto_1

    .line 273
    :cond_6
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mCurrentTouchProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TouchEventProcessor;->processTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_7
    :goto_1
    return v3
.end method

.method public processKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 7

    .line 345
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/16 v2, 0x19

    const/4 v3, 0x0

    if-ne v0, v2, :cond_1

    return v3

    :cond_1
    const/16 v2, 0x18

    if-ne v0, v2, :cond_2

    return v3

    .line 349
    :cond_2
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-eqz v2, :cond_3

    return v1

    .line 350
    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    const/4 v4, 0x2

    if-ne v2, v4, :cond_4

    return v1

    :cond_4
    if-ne v2, v1, :cond_5

    .line 355
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    move-result v2

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_5

    return v1

    .line 359
    :cond_5
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    move-result v2

    and-int/2addr v2, v4

    if-ne v2, v4, :cond_7

    const/16 v2, 0x42

    if-ne v0, v2, :cond_6

    return v1

    .line 361
    :cond_6
    sget-object v0, Lnet/kdt/pojavlaunch/MainActivity;->touchCharInput:Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/keyboard/TouchCharInput;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    return v1

    .line 366
    :cond_7
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v2

    if-eqz v2, :cond_c

    .line 367
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getSource()I

    move-result v2

    const v4, 0x20004

    and-int/2addr v2, v4

    if-eq v2, v4, :cond_8

    .line 368
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getSource()I

    move-result v2

    const/16 v4, 0x2002

    and-int/2addr v2, v4

    if-ne v2, v4, :cond_c

    :cond_8
    const/4 v2, 0x4

    if-ne v0, v2, :cond_a

    .line 370
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_9

    const/4 v3, 0x1

    :cond_9
    const/4 p1, 0x3

    invoke-static {p1, v3}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    return v1

    :cond_a
    const/16 v4, 0x7d

    if-ne v0, v4, :cond_c

    .line 373
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_b

    const/4 v3, 0x1

    :cond_b
    invoke-static {v2, v3}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    return v1

    .line 379
    :cond_c
    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGamepadEvent(Landroid/view/KeyEvent;)Z

    move-result v2

    .line 380
    sget-boolean v4, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz v4, :cond_d

    if-eqz v2, :cond_d

    .line 381
    new-instance v4, Landroid/view/KeyEvent;

    invoke-direct {v4, p1}, Landroid/view/KeyEvent;-><init>(Landroid/view/KeyEvent;)V

    .line 382
    sget-object v5, Lnet/kdt/pojavlaunch/PojavApplication;->sExecutorService:Ljava/util/concurrent/ExecutorService;

    new-instance v6, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;

    invoke-direct {v6, p0, v0, v4}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda7;-><init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;ILandroid/view/KeyEvent;)V

    invoke-interface {v5, v6}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_d
    if-eqz v2, :cond_f

    .line 391
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

    if-nez v0, :cond_e

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    invoke-direct {p0, p0, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->createGamepad(Landroid/view/View;Landroid/view/InputDevice;)V

    .line 393
    :cond_e
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mInputManager:Lfr/spse/gamepad_remapper/RemapperManager;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mGamepadHandler:Lfr/spse/gamepad_remapper/GamepadHandler;

    invoke-virtual {v0, v2, p1, v3}, Lfr/spse/gamepad_remapper/RemapperManager;->handleKeyEventInput(Landroid/content/Context;Landroid/view/KeyEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z

    return v1

    .line 397
    :cond_f
    invoke-static {v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getIndexByKey(I)I

    move-result v0

    .line 398
    invoke-static {v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->containsIndex(I)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 399
    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->execKey(Landroid/view/KeyEvent;I)V

    return v1

    .line 404
    :cond_10
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    move-result p1

    const/16 v0, 0x400

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_11

    goto :goto_0

    :cond_11
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public refreshSize()V
    .locals 1

    const/4 v0, 0x0

    .line 436
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->refreshSize(Z)V

    return-void
.end method

.method public refreshSize(Z)V
    .locals 5

    .line 441
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->isInLayout()Z

    move-result v0

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    .line 442
    new-instance p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda6;-><init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;)V

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 450
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getWidth()I

    move-result p1

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools;->getDisplayFriendlyRes(IF)I

    move-result p1

    .line 451
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getHeight()I

    move-result v0

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/Tools;->getDisplayFriendlyRes(IF)I

    move-result v0

    .line 452
    const-string v1, "MGLSurface"

    const/4 v2, 0x1

    if-lt v0, v2, :cond_6

    if-ge p1, v2, :cond_1

    goto :goto_1

    .line 456
    :cond_1
    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    .line 457
    sput v0, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    .line 458
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurface:Landroid/view/View;

    if-nez p1, :cond_2

    .line 459
    const-string p1, "Attempt to refresh size on null surface"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 462
    :cond_2
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->useSurfaceView:Z

    if-eqz v0, :cond_3

    .line 463
    check-cast p1, Landroid/view/SurfaceView;

    .line 464
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 465
    invoke-virtual {p1}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    invoke-interface {p1, v0, v1}, Landroid/view/SurfaceHolder;->setFixedSize(II)V

    goto :goto_0

    .line 468
    :cond_3
    check-cast p1, Landroid/view/TextureView;

    .line 469
    invoke-virtual {p1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 470
    invoke-virtual {p1}, Landroid/view/TextureView;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object p1

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    invoke-virtual {p1, v0, v1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 473
    :cond_4
    :goto_0
    sget-boolean p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-eqz p1, :cond_5

    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getSDLSurface()Lorg/libsdl/app/SDLSurface;

    move-result-object p1

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    invoke-virtual {p1, v0, v1}, Lorg/libsdl/app/SDLSurface;->nativeResize(II)V

    .line 475
    :cond_5
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    invoke-static {p1, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendUpdateWindowSize(II)V

    return-void

    .line 453
    :cond_6
    :goto_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    aput-object v0, v3, v2

    const-string p1, "Impossible resolution : %dx%d"

    invoke-static {p1, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setSurfaceReadyListener(Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;)V
    .locals 1

    .line 549
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 550
    :try_start_0
    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListener:Lnet/kdt/pojavlaunch/MinecraftGLSurface$SurfaceReadyListener;

    .line 551
    iget-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurfaceReadyListenerLock:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 552
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public start(ZLnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;)V
    .locals 3

    .line 132
    invoke-static {}, Lnet/kdt/pojavlaunch/Tools;->isAndroid8OrHigher()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->setUpPointerCapture(Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;)V

    .line 133
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mInGUIProcessor:Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;

    invoke-virtual {v0, p2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/InGUIEventProcessor;->setAbstractTouchpad(Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;)V

    const/4 p2, 0x1

    .line 139
    :try_start_0
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->useSurfaceView:Z

    if-eqz v0, :cond_1

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->LOCAL_RENDERER:Ljava/lang/String;

    const-string v1, "opengles3_desktopgl_zink_kopper"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "angelica"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->hasMods([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "lwjgl3ify-3"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 141
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->hasMods([Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->useSurfaceView:Z
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    .line 143
    :goto_1
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->useSurfaceView:Z

    if-eqz v0, :cond_2

    .line 144
    new-instance p2, Landroid/view/SurfaceView;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    .line 145
    iput-object p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurface:Landroid/view/View;

    .line 146
    invoke-virtual {p2}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    .line 147
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mNativeSurface:Landroid/view/Surface;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->setupSDL(Landroid/content/Context;Landroid/view/Surface;Landroid/view/ViewGroup;)V

    .line 148
    invoke-virtual {p2}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$1;-><init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Z)V

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 184
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 186
    :cond_2
    new-instance v0, Landroid/view/TextureView;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/TextureView;-><init>(Landroid/content/Context;)V

    .line 187
    invoke-virtual {v0, p2}, Landroid/view/TextureView;->setOpaque(Z)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 188
    invoke-virtual {v0, p2}, Landroid/view/TextureView;->setAlpha(F)V

    .line 189
    iput-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->mSurface:Landroid/view/View;

    .line 191
    new-instance p2, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;

    invoke-direct {p2, p0, p1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface$2;-><init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Z)V

    invoke-virtual {v0, p2}, Landroid/view/TextureView;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    .line 232
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :goto_2
    return-void
.end method
