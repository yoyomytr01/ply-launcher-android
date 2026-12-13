.class public Lorg/lwjgl/glfw/CallbackBridge;
.super Ljava/lang/Object;
.source "CallbackBridge.java"


# static fields
.field private static final ACTION_INIT_LAUNCHER_INTEGRATION:I = 0x0

.field private static final ACTION_SEND_TEXTBOX_RECT:I = 0x1

.field public static final CLIPBOARD_COPY:I = 0x7d0

.field public static final CLIPBOARD_OPEN:I = 0x7d2

.field public static final CLIPBOARD_PASTE:I = 0x7d1

.field private static final NOTIF_TYPE_SDL:I

.field public static deltaX:F

.field public static deltaY:F

.field private static final grabListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lnet/kdt/pojavlaunch/GrabListener;",
            ">;"
        }
    .end annotation
.end field

.field public static volatile holdingAlt:Z

.field public static volatile holdingCapslock:Z

.field public static volatile holdingCtrl:Z

.field public static volatile holdingNumlock:Z

.field public static volatile holdingShift:Z

.field private static isGrabbing:Z

.field public static mouseX:F

.field public static mouseY:F

.field public static volatile physicalHeight:I

.field public static volatile physicalWidth:I

.field public static final sChoreographer:Landroid/view/Choreographer;

.field private static sDirectGamepadEnableHandler:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepadEnableHandler;",
            ">;"
        }
    .end annotation
.end field

.field public static final sGamepadAxisBuffer:Ljava/nio/FloatBuffer;

.field public static final sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

.field public static sGamepadDirectInput:Z

.field private static sMouseButtonState:I

.field public static volatile windowHeight:I

.field public static volatile windowWidth:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 28
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v0

    sput-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sChoreographer:Landroid/view/Choreographer;

    const/4 v0, 0x0

    .line 29
    sput-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing:Z

    .line 30
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lorg/lwjgl/glfw/CallbackBridge;->grabListeners:Ljava/util/ArrayList;

    .line 46
    sput-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadDirectInput:Z

    .line 47
    sput v0, Lorg/lwjgl/glfw/CallbackBridge;->sMouseButtonState:I

    .line 375
    const-string v0, "pojavexec"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 376
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->nativeCreateGamepadButtonBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    sput-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadButtonBuffer:Ljava/nio/ByteBuffer;

    .line 377
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->createGamepadAxisBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    sput-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadAxisBuffer:Ljava/nio/FloatBuffer;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static accessAndroidClipboard(ILjava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_0

    return-object v0

    .line 216
    :pswitch_0
    invoke-static {p1}, Lnet/kdt/pojavlaunch/MainActivity;->openLink(Ljava/lang/String;)V

    return-object v0

    .line 209
    :pswitch_1
    sget-object p0, Lnet/kdt/pojavlaunch/MainActivity;->GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager;

    invoke-virtual {p0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lnet/kdt/pojavlaunch/MainActivity;->GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager;

    invoke-virtual {p0}, Landroid/content/ClipboardManager;->getPrimaryClipDescription()Landroid/content/ClipDescription;

    move-result-object p0

    const-string p1, "text/plain"

    invoke-virtual {p0, p1}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 210
    sget-object p0, Lnet/kdt/pojavlaunch/MainActivity;->GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager;

    invoke-virtual {p0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 212
    :cond_0
    const-string p0, ""

    return-object p0

    .line 205
    :pswitch_2
    sget-object p0, Lnet/kdt/pojavlaunch/MainActivity;->GLOBAL_CLIPBOARD:Landroid/content/ClipboardManager;

    const-string v1, "Copy"

    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x7d0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static addGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V
    .locals 2

    .line 332
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->grabListeners:Ljava/util/ArrayList;

    monitor-enter v0

    .line 333
    :try_start_0
    sget-boolean v1, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing:Z

    invoke-interface {p0, v1}, Lnet/kdt/pojavlaunch/GrabListener;->onGrabState(Z)V

    .line 334
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 335
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static createGamepadAxisBuffer()Ljava/nio/FloatBuffer;
    .locals 2

    .line 344
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->nativeCreateGamepadAxisBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 346
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    return-object v0
.end method

.method private static getAndroidDPI()F
    .locals 2

    .line 354
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 355
    invoke-virtual {v0}, Landroid/util/DisplayMetrics;->setToDefaults()V

    .line 357
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float v0, v0, v1

    return v0
.end method

.method public static getCurrentMods()I
    .locals 2

    .line 267
    sget-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->holdingAlt:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 269
    :goto_0
    sget-boolean v1, Lorg/lwjgl/glfw/CallbackBridge;->holdingCapslock:Z

    if-eqz v1, :cond_1

    or-int/lit8 v0, v0, 0x10

    .line 271
    :cond_1
    sget-boolean v1, Lorg/lwjgl/glfw/CallbackBridge;->holdingCtrl:Z

    if-eqz v1, :cond_2

    or-int/lit8 v0, v0, 0x2

    .line 273
    :cond_2
    sget-boolean v1, Lorg/lwjgl/glfw/CallbackBridge;->holdingNumlock:Z

    if-eqz v1, :cond_3

    or-int/lit8 v0, v0, 0x20

    .line 275
    :cond_3
    sget-boolean v1, Lorg/lwjgl/glfw/CallbackBridge;->holdingShift:Z

    if-eqz v1, :cond_4

    or-int/lit8 v0, v0, 0x1

    :cond_4
    return v0
.end method

.method public static isGrabbing()Z
    .locals 1

    .line 196
    sget-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing:Z

    return v0
.end method

.method static synthetic lambda$onGrabStateChanged$1(ZJ)V
    .locals 1

    .line 321
    sget-boolean p1, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing:Z

    if-eq p1, p0, :cond_0

    return-void

    .line 323
    :cond_0
    sget-object p1, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Grab changed : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 324
    sget-object p1, Lorg/lwjgl/glfw/CallbackBridge;->grabListeners:Ljava/util/ArrayList;

    monitor-enter p1

    .line 325
    :try_start_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/GrabListener;

    invoke-interface {v0, p0}, Lnet/kdt/pojavlaunch/GrabListener;->onGrabState(Z)V

    goto :goto_0

    .line 326
    :cond_1
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method static synthetic lambda$putMouseEventWithCoords$0(IFFJ)V
    .locals 0

    const/4 p3, 0x0

    .line 51
    invoke-static {p0, p3, p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->putMouseEventWithCoords(IZFF)V

    return-void
.end method

.method private static native nativeCreateGamepadAxisBuffer()Ljava/nio/ByteBuffer;
.end method

.method private static native nativeCreateGamepadButtonBuffer()Ljava/nio/ByteBuffer;
.end method

.method private static native nativeSendChar(C)Z
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method private static native nativeSendCharMods(CI)Z
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method private static native nativeSendCursorPos(FF)V
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method private static native nativeSendKey(IIII)V
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method private static native nativeSendMouseButton(III)V
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method private static native nativeSendScreenSize(II)V
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method private static native nativeSendScroll(DD)V
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native nativeSetUseInputStackQueue(Z)V
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static native nativeSetWindowAttrib(II)V
.end method

.method public static varargs notifyLauncher(I[I)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    goto :goto_0

    .line 238
    :cond_0
    aget p0, p1, v0

    if-nez p0, :cond_2

    .line 242
    :try_start_0
    const-string p0, "SDL3"

    invoke-static {p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 243
    const-string p0, "SDL2"

    invoke-static {p0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 244
    invoke-static {}, Lorg/libsdl/app/SDL;->setupJNI()V

    .line 245
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->onDirectInputEnable()V

    const/4 p0, 0x1

    .line 246
    sput-boolean p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    .line 247
    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getSDLSurface()Lorg/libsdl/app/SDLSurface;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 249
    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getSDLSurface()Lorg/libsdl/app/SDLSurface;

    move-result-object v1

    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    sget v3, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    invoke-virtual {v1, v2, v3}, Lorg/libsdl/app/SDLSurface;->nativeResize(II)V

    .line 251
    :cond_1
    const-string v1, "Amethyst-Android: SDL support enabled!"

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 254
    :catch_0
    const-string p0, "Amethyst-Android: Failed to initialize SDL launcher-side integration! We will likely crash"

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 257
    :cond_2
    aget p0, p1, v0

    :goto_0
    return v0
.end method

.method private static onDirectInputEnable()V
    .locals 2

    .line 308
    const-string v0, "CallbackBridge"

    const-string v1, "onDirectInputEnable()"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sDirectGamepadEnableHandler:Ljava/lang/ref/WeakReference;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->getWeakReference(Ljava/lang/ref/WeakReference;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepadEnableHandler;

    if-eqz v0, :cond_0

    .line 310
    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepadEnableHandler;->onDirectGamepadEnabled()V

    :cond_0
    const/4 v0, 0x1

    .line 311
    sput-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->sGamepadDirectInput:Z

    return-void
.end method

.method private static onGrabStateChanged(Z)V
    .locals 4

    .line 318
    sput-boolean p0, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing:Z

    .line 319
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sChoreographer:Landroid/view/Choreographer;

    new-instance v1, Lorg/lwjgl/glfw/CallbackBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lorg/lwjgl/glfw/CallbackBridge$$ExternalSyntheticLambda0;-><init>(Z)V

    const-wide/16 v2, 0x10

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/Choreographer;->postFrameCallbackDelayed(Landroid/view/Choreographer$FrameCallback;J)V

    return-void
.end method

.method public static putMouseEventWithCoords(IFF)V
    .locals 2

    const/4 v0, 0x1

    .line 50
    invoke-static {p0, v0, p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->putMouseEventWithCoords(IZFF)V

    .line 51
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sChoreographer:Landroid/view/Choreographer;

    new-instance v1, Lorg/lwjgl/glfw/CallbackBridge$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lorg/lwjgl/glfw/CallbackBridge$$ExternalSyntheticLambda1;-><init>(IFF)V

    const-wide/16 p0, 0x21

    invoke-virtual {v0, v1, p0, p1}, Landroid/view/Choreographer;->postFrameCallbackDelayed(Landroid/view/Choreographer$FrameCallback;J)V

    return-void
.end method

.method public static putMouseEventWithCoords(IZFF)V
    .locals 0

    .line 55
    invoke-static {p2, p3}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    .line 56
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result p2

    invoke-static {p0, p2, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseKeycode(IIZ)V

    return-void
.end method

.method public static removeGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V
    .locals 1

    .line 338
    sget-object v0, Lorg/lwjgl/glfw/CallbackBridge;->grabListeners:Ljava/util/ArrayList;

    monitor-enter v0

    .line 339
    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 340
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static sendChar(CI)V
    .locals 0

    .line 110
    invoke-static {p0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendCharMods(CI)Z

    .line 111
    invoke-static {p0}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendChar(C)Z

    .line 112
    sget-boolean p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-nez p1, :cond_0

    return-void

    .line 113
    :cond_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getAndroidKeycode(C)I

    move-result p1

    invoke-static {p1}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    .line 114
    invoke-static {p0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getAndroidKeycode(C)I

    move-result p0

    invoke-static {p0}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V

    return-void
.end method

.method public static sendCursorPos(FF)V
    .locals 3

    .line 61
    sput p0, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    .line 62
    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    .line 63
    invoke-static {p0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendCursorPos(FF)V

    .line 65
    sget-boolean v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-nez v0, :cond_0

    return-void

    .line 66
    :cond_0
    sget-boolean v0, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing:Z

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-nez v0, :cond_1

    .line 67
    invoke-static {v2, v1, p0, p1, v2}, Lorg/libsdl/app/SDLActivity;->onNativeMouse(IIFFZ)V

    goto :goto_0

    .line 69
    :cond_1
    sget p0, Lorg/lwjgl/glfw/CallbackBridge;->deltaX:F

    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->deltaY:F

    const/4 v0, 0x1

    invoke-static {v2, v1, p0, p1, v0}, Lorg/libsdl/app/SDLActivity;->onNativeMouse(IIFFZ)V

    :goto_0
    return-void
.end method

.method public static sendKeyPress(I)V
    .locals 2

    .line 134
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(IIZ)V

    .line 135
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(IIZ)V

    return-void
.end method

.method public static sendKeyPress(ICIIZ)V
    .locals 0

    .line 126
    invoke-static {p0, p1, p2, p3, p4}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeycode(ICIIZ)V

    return-void
.end method

.method public static sendKeyPress(ICIZ)V
    .locals 1

    const/4 v0, 0x0

    .line 130
    invoke-static {p0, p1, v0, p2, p3}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(ICIIZ)V

    return-void
.end method

.method public static sendKeyPress(IIIZ)V
    .locals 1

    const/4 v0, 0x0

    .line 122
    invoke-static {p0, v0, p1, p2, p3}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(ICIIZ)V

    return-void
.end method

.method public static sendKeyPress(IIZ)V
    .locals 1

    const/4 v0, 0x0

    .line 118
    invoke-static {p0, v0, p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(IIIZ)V

    return-void
.end method

.method public static sendKeycode(ICIIZ)V
    .locals 0

    if-eqz p0, :cond_0

    .line 85
    invoke-static {p0, p2, p4, p3}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendKey(IIII)V

    :cond_0
    if-eqz p4, :cond_1

    .line 89
    invoke-static {p1}, Ljava/lang/Character;->isISOControl(C)Z

    move-result p2

    if-nez p2, :cond_1

    .line 90
    invoke-static {p1, p3}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendCharMods(CI)Z

    .line 91
    invoke-static {p1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendChar(C)Z

    .line 93
    :cond_1
    sget-boolean p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-nez p1, :cond_2

    return-void

    :cond_2
    if-eqz p4, :cond_3

    .line 95
    invoke-static {p0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getAndroidKeycode(I)I

    move-result p1

    invoke-static {p1}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    goto :goto_0

    .line 96
    :cond_3
    invoke-static {p0}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getAndroidKeycode(I)I

    move-result p1

    invoke-static {p1}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V

    .line 99
    :goto_0
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result p1

    if-eqz p1, :cond_4

    const/16 p1, 0x30

    if-lt p0, p1, :cond_4

    const/16 p2, 0x39

    if-gt p0, p2, :cond_4

    .line 101
    invoke-static {}, Lorg/libsdl/app/SDLActivity;->getContext()Landroid/app/Activity;

    move-result-object p2

    check-cast p2, Lnet/kdt/pojavlaunch/MainActivity;

    sub-int/2addr p0, p1

    invoke-virtual {p2, p0}, Lnet/kdt/pojavlaunch/MainActivity;->setmLastIndex(I)V

    :cond_4
    return-void
.end method

.method public static sendMouseButton(IZ)V
    .locals 1

    .line 139
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v0

    invoke-static {p0, v0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseKeycode(IIZ)V

    return-void
.end method

.method public static sendMouseKeycode(I)V
    .locals 2

    .line 180
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseKeycode(IIZ)V

    .line 181
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseKeycode(IIZ)V

    return-void
.end method

.method public static sendMouseKeycode(IIZ)V
    .locals 3

    .line 144
    invoke-static {p0, p2, p1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendMouseButton(III)V

    .line 145
    sget-boolean p1, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 p1, -0x1

    const/4 v0, 0x1

    if-eqz p0, :cond_4

    const/4 v1, 0x2

    if-eq p0, v0, :cond_5

    const/4 v2, 0x4

    if-eq p0, v1, :cond_3

    const/4 v1, 0x3

    if-eq p0, v1, :cond_2

    if-eq p0, v2, :cond_1

    const/4 v1, -0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    goto :goto_0

    :cond_2
    const/16 v1, 0x10

    goto :goto_0

    :cond_3
    const/4 v1, 0x4

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    :cond_5
    :goto_0
    if-eq v1, p1, :cond_7

    if-eqz p2, :cond_6

    .line 171
    sget p0, Lorg/lwjgl/glfw/CallbackBridge;->sMouseButtonState:I

    or-int/2addr p0, v1

    sput p0, Lorg/lwjgl/glfw/CallbackBridge;->sMouseButtonState:I

    goto :goto_1

    .line 173
    :cond_6
    sget p0, Lorg/lwjgl/glfw/CallbackBridge;->sMouseButtonState:I

    not-int p1, v1

    and-int/2addr p0, p1

    sput p0, Lorg/lwjgl/glfw/CallbackBridge;->sMouseButtonState:I

    .line 175
    :goto_1
    sget p0, Lorg/lwjgl/glfw/CallbackBridge;->sMouseButtonState:I

    xor-int/lit8 p1, p2, 0x1

    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    const/4 v1, 0x0

    invoke-static {p0, p1, p2, v0, v1}, Lorg/libsdl/app/SDLActivity;->onNativeMouse(IIFFZ)V

    :cond_7
    return-void
.end method

.method public static sendScroll(FF)V
    .locals 4

    float-to-double v0, p0

    float-to-double v2, p1

    .line 185
    invoke-static {v0, v1, v2, v3}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendScroll(DD)V

    .line 186
    sget-boolean v0, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->sdlEnabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x8

    const/4 v1, 0x0

    .line 187
    invoke-static {v1, v0, p0, p1, v1}, Lorg/libsdl/app/SDLActivity;->onNativeMouse(IIFFZ)V

    return-void
.end method

.method public static sendUpdateWindowSize(II)V
    .locals 0

    .line 191
    invoke-static {p0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->nativeSendScreenSize(II)V

    return-void
.end method

.method public static setDirectGamepadEnableHandler(Lnet/kdt/pojavlaunch/customcontrols/gamepad/direct/DirectGamepadEnableHandler;)V
    .locals 1

    .line 350
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lorg/lwjgl/glfw/CallbackBridge;->sDirectGamepadEnableHandler:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static setModifiers(IZ)V
    .locals 1

    const/16 v0, 0x118

    if-eq p0, v0, :cond_1

    const/16 v0, 0x11a

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 292
    :pswitch_0
    sput-boolean p1, Lorg/lwjgl/glfw/CallbackBridge;->holdingAlt:Z

    return-void

    .line 288
    :pswitch_1
    sput-boolean p1, Lorg/lwjgl/glfw/CallbackBridge;->holdingCtrl:Z

    return-void

    .line 284
    :pswitch_2
    sput-boolean p1, Lorg/lwjgl/glfw/CallbackBridge;->holdingShift:Z

    return-void

    .line 300
    :cond_0
    sput-boolean p1, Lorg/lwjgl/glfw/CallbackBridge;->holdingNumlock:Z

    :goto_0
    return-void

    .line 296
    :cond_1
    sput-boolean p1, Lorg/lwjgl/glfw/CallbackBridge;->holdingCapslock:Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x154
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
