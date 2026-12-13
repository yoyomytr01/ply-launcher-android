.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;
.super Ljava/lang/Object;
.source "Gamepad.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/GrabListener;
.implements Lfr/spse/gamepad_remapper/GamepadHandler;


# static fields
.field private static final MOUSE_MAX_ACCELERATION:D = 2.0


# instance fields
.field private isGrabbing:Z

.field private mCurrentJoystickDirection:I

.field private mCurrentMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

.field private mGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

.field private final mGuiScaleListener:Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;

.field private mLastFrameTime:J

.field private mLastHorizontalValue:F

.field private mLastVerticalValue:F

.field private final mLeftJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

.field private final mMapProvider:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;

.field private mMenuMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

.field private mMouseAngle:D

.field private mMouseMagnitude:D

.field private mMouseSensitivity:D

.field private final mPointerImageView:Landroid/widget/ImageView;

.field private mRemoved:Z

.field private final mRightJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

.field private final mScreenChoreographer:Landroid/view/Choreographer;

.field private final mSensitivityFactor:D


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/InputDevice;Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;Z)V
    .locals 4

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    const/high16 v1, 0x44870000    # 1080.0f

    div-float/2addr v1, v0

    float-to-double v0, v1

    const-wide v2, 0x3ff6666666666666L    # 1.4

    mul-double v0, v0, v2

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mSensitivityFactor:D

    const/4 v0, -0x1

    .line 61
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentJoystickDirection:I

    const/4 v0, 0x0

    .line 64
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastHorizontalValue:F

    .line 65
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastVerticalValue:F

    const-wide/high16 v0, 0x4033000000000000L    # 19.0

    .line 71
    iput-wide v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseSensitivity:D

    .line 85
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mGuiScaleListener:Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;

    const/4 v1, 0x0

    .line 90
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mRemoved:Z

    .line 94
    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEADZONE_SCALE:F

    invoke-static {v2}, Lfr/spse/gamepad_remapper/Settings;->setDeadzoneScale(F)V

    .line 96
    invoke-static {}, Landroid/view/Choreographer;->getInstance()Landroid/view/Choreographer;

    move-result-object v2

    iput-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mScreenChoreographer:Landroid/view/Choreographer;

    .line 97
    new-instance v3, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$1;

    invoke-direct {v3, p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;)V

    .line 104
    invoke-virtual {v2, v3}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    .line 105
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    iput-wide v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastFrameTime:J

    .line 108
    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->addMCOptionListener(Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;)V

    .line 110
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;-><init>(IILandroid/view/InputDevice;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLeftJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    .line 111
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    const/16 v2, 0xb

    const/16 v3, 0xe

    invoke-direct {v0, v2, v3, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;-><init>(IILandroid/view/InputDevice;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mRightJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    .line 114
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    .line 115
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    .line 116
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f08007d

    invoke-virtual {p2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p2

    invoke-static {v2, v3, p2}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 117
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/graphics/drawable/Drawable;->setFilterBitmap(Z)V

    .line 119
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->getMcScale()I

    move-result p2

    mul-int/lit8 p2, p2, 0x16

    int-to-float p2, p2

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    div-float/2addr p2, v1

    float-to-int p2, p2

    .line 120
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    iput-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMapProvider:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;

    .line 124
    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    int-to-float p2, p2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p2, v1

    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-static {p2, v2}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    if-eqz p4, :cond_0

    .line 127
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 131
    :cond_0
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    div-int/lit8 p1, p1, 0x2

    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    div-int/lit8 p2, p2, 0x2

    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->placePointerView(II)V

    .line 133
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->reloadGamepadMaps()V

    .line 134
    invoke-interface {p3, p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;->attachGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;J)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->tick(J)V

    return-void
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;)Z
    .locals 0

    .line 53
    iget-boolean p0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mRemoved:Z

    return p0
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;)Landroid/view/Choreographer;
    .locals 0

    .line 53
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mScreenChoreographer:Landroid/view/Choreographer;

    return-object p0
.end method

.method private getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 1

    .line 278
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    return-object v0
.end method

.method public static isGamepadEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 199
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getSource()I

    move-result v0

    const/16 v1, 0x401

    and-int/2addr v0, v1

    if-eq v0, v1, :cond_0

    .line 200
    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/InputDevice;->getSources()I

    move-result v0

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_1

    .line 202
    :cond_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDpad;->isDpadEvent(Landroid/view/KeyEvent;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isGamepadEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 195
    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->isJoystickEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method private placePointerView(II)V
    .locals 3

    .line 316
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setX(F)V

    .line 317
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    int-to-float p2, p2

    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    sub-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setY(F)V

    return-void
.end method

.method private static sendDirectionalKeycode(IZLnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;)V
    .locals 0

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    .line 294
    :pswitch_0
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    .line 295
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    goto :goto_0

    .line 298
    :pswitch_1
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    goto :goto_0

    .line 301
    :pswitch_2
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    .line 302
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    goto :goto_0

    .line 305
    :pswitch_3
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    goto :goto_0

    .line 308
    :pswitch_4
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    .line 309
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    goto :goto_0

    .line 284
    :pswitch_5
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    goto :goto_0

    .line 287
    :pswitch_6
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    .line 288
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    goto :goto_0

    .line 291
    :pswitch_7
    iget-object p0, p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static sendInput([SZ)V
    .locals 5

    .line 165
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-short v3, p0, v2

    const/4 v4, 0x0

    packed-switch v3, :pswitch_data_0

    .line 186
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v4

    invoke-static {v3, v4, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(IIZ)V

    .line 187
    invoke-static {v3, p1}, Lorg/lwjgl/glfw/CallbackBridge;->setModifiers(IZ)V

    goto :goto_1

    :pswitch_0
    if-eqz p1, :cond_0

    const/high16 v3, -0x40800000    # -1.0f

    .line 168
    invoke-static {v4, v3}, Lorg/lwjgl/glfw/CallbackBridge;->sendScroll(FF)V

    goto :goto_1

    :pswitch_1
    if-eqz p1, :cond_0

    const/high16 v3, 0x3f800000    # 1.0f

    .line 171
    invoke-static {v4, v3}, Lorg/lwjgl/glfw/CallbackBridge;->sendScroll(FF)V

    goto :goto_1

    .line 174
    :pswitch_2
    invoke-static {v1, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    goto :goto_1

    :pswitch_3
    const/4 v3, 0x2

    .line 177
    invoke-static {v3, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    goto :goto_1

    :pswitch_4
    const/4 v3, 0x1

    .line 180
    invoke-static {v3, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    :cond_0
    :goto_1
    :pswitch_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private tick(J)V
    .locals 6

    .line 211
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p1

    .line 212
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastHorizontalValue:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastVerticalValue:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3

    .line 214
    :cond_0
    iget-wide p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseMagnitude:D

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v2

    if-lez v0, :cond_1

    move-wide p1, v2

    .line 218
    :cond_1
    iget-wide v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseAngle:D

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double v2, v2, p1

    iget-wide v4, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseSensitivity:D

    mul-double v2, v2, v4

    double-to-float v0, v2

    .line 219
    iget-wide v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseAngle:D

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double v2, v2, p1

    iget-wide p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseSensitivity:D

    mul-double v2, v2, p1

    double-to-float p1, v2

    .line 220
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 221
    iget-wide v4, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastFrameTime:J

    sub-long v4, v2, v4

    long-to-float p2, v4

    const v4, 0x4b7e502a    # 1.6666666E7f

    div-float/2addr p2, v4

    mul-float v0, v0, p2

    mul-float p1, p1, p2

    .line 225
    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    add-float/2addr p2, v0

    sput p2, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    .line 226
    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    sub-float/2addr p2, p1

    sput p2, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    .line 228
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGrabbing:Z

    if-nez p1, :cond_2

    .line 229
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    int-to-float p2, p2

    invoke-static {p1, v1, p2}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result p1

    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    .line 230
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    int-to-float p2, p2

    invoke-static {p1, v1, p2}, Landroidx/core/math/MathUtils;->clamp(FFF)F

    move-result p1

    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    .line 231
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    div-float/2addr p1, p2

    float-to-int p1, p1

    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    div-float/2addr p2, v0

    float-to-int p2, p2

    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->placePointerView(II)V

    .line 235
    :cond_2
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget p2, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    invoke-static {p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    move-wide p1, v2

    .line 239
    :cond_3
    iput-wide p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastFrameTime:J

    return-void
.end method

.method private updateDirectionalJoystick()V
    .locals 3

    .line 265
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGrabbing:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLeftJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mRightJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    .line 267
    :goto_0
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentJoystickDirection:I

    .line 268
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getHeightDirection()I

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentJoystickDirection:I

    if-ne v0, v1, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    .line 272
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->sendDirectionalKeycode(IZLnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;)V

    .line 273
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentJoystickDirection:I

    const/4 v1, 0x1

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->sendDirectionalKeycode(IZLnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;)V

    return-void
.end method

.method private updateMouseJoystick()V
    .locals 4

    .line 243
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGrabbing:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mRightJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLeftJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    .line 244
    :goto_0
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getHorizontalAxis()F

    move-result v1

    .line 245
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getVerticalAxis()F

    move-result v2

    .line 246
    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastHorizontalValue:F

    cmpl-float v3, v1, v3

    if-nez v3, :cond_2

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastVerticalValue:F

    cmpl-float v3, v2, v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 256
    :cond_1
    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastHorizontalValue:F

    .line 257
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastVerticalValue:F

    .line 259
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getMagnitude()D

    move-result-wide v1

    iput-wide v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseMagnitude:D

    .line 260
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getAngleRadian()D

    move-result-wide v0

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseAngle:D

    return-void

    .line 247
    :cond_2
    :goto_1
    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastHorizontalValue:F

    .line 248
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLastVerticalValue:F

    .line 250
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getMagnitude()D

    move-result-wide v1

    iput-wide v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseMagnitude:D

    .line 251
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getAngleRadian()D

    move-result-wide v0

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseAngle:D

    .line 253
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->tick(J)V

    return-void
.end method


# virtual methods
.method public handleGamepadInput(IF)V
    .locals 9

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    const/4 v2, 0x0

    cmpl-float v0, p2, v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_d

    if-eq p1, v1, :cond_c

    const/16 v3, 0xb

    if-eq p1, v3, :cond_b

    const/16 v3, 0x60

    if-eq p1, v3, :cond_a

    const/16 v3, 0x61

    if-eq p1, v3, :cond_9

    const/16 v3, 0x63

    if-eq p1, v3, :cond_8

    const/16 v3, 0x64

    if-eq p1, v3, :cond_7

    const-wide v3, -0x4014cccccccccccdL    # -0.85

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    const-wide v7, 0x3feb333333333333L    # 0.85

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    const/16 p1, 0x20

    .line 454
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result p2

    invoke-static {p1, p2, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(IIZ)V

    goto/16 :goto_7

    .line 412
    :pswitch_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 409
    :pswitch_1
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_START:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 384
    :pswitch_2
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 381
    :pswitch_3
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 376
    :pswitch_4
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 373
    :pswitch_5
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 368
    :pswitch_6
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 365
    :pswitch_7
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 401
    :pswitch_8
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    .line 402
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    .line 403
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    .line 404
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 398
    :pswitch_9
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 395
    :pswitch_a
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 392
    :pswitch_b
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 389
    :pswitch_c
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 447
    :pswitch_d
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    float-to-double v3, p2

    cmpl-double p2, v3, v5

    if-lez p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p1, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 450
    :pswitch_e
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    float-to-double v3, p2

    cmpl-double p2, v3, v5

    if-lez p2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p1, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 421
    :pswitch_f
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    float-to-double v5, p2

    cmpl-double p2, v5, v7

    if-lez p2, :cond_3

    const/4 p2, 0x1

    goto :goto_3

    :cond_3
    const/4 p2, 0x0

    :goto_3
    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    .line 422
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    cmpg-double p2, v5, v3

    if-gez p2, :cond_4

    goto :goto_4

    :cond_4
    const/4 v1, 0x0

    :goto_4
    invoke-virtual {p1, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto/16 :goto_7

    .line 417
    :pswitch_10
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    float-to-double v5, p2

    cmpl-double p2, v5, v7

    if-lez p2, :cond_5

    const/4 p2, 0x1

    goto :goto_5

    :cond_5
    const/4 p2, 0x0

    :goto_5
    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    .line 418
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    cmpg-double p2, v5, v3

    if-gez p2, :cond_6

    goto :goto_6

    :cond_6
    const/4 v1, 0x0

    :goto_6
    invoke-virtual {p1, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto :goto_7

    .line 441
    :pswitch_11
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mRightJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->setYAxisValue(F)V

    .line 442
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->updateJoysticks()V

    goto :goto_7

    .line 360
    :cond_7
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto :goto_7

    .line 357
    :cond_8
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto :goto_7

    .line 354
    :cond_9
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto :goto_7

    .line 351
    :cond_a
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->getCurrentMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->update(Z)V

    goto :goto_7

    .line 437
    :cond_b
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mRightJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->setXAxisValue(F)V

    .line 438
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->updateJoysticks()V

    goto :goto_7

    .line 431
    :cond_c
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLeftJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->setYAxisValue(F)V

    .line 432
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->updateJoysticks()V

    goto :goto_7

    .line 427
    :cond_d
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mLeftJoystick:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->setXAxisValue(F)V

    .line 428
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->updateJoysticks()V

    :goto_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x66
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method synthetic lambda$new$0$net-kdt-pojavlaunch-customcontrols-gamepad-Gamepad()V
    .locals 1

    .line 86
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->getMcScale()I

    move-result v0

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->notifyGUISizeChange(I)V

    return-void
.end method

.method synthetic lambda$notifyGUISizeChange$1$net-kdt-pojavlaunch-customcontrols-gamepad-Gamepad(I)V
    .locals 2

    .line 159
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, p1, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public notifyGUISizeChange(I)V
    .locals 2

    mul-int/lit8 p1, p1, 0x16

    int-to-float p1, p1

    .line 158
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    div-float/2addr p1, v0

    float-to-int p1, p1

    .line 159
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onGrabState(Z)V
    .locals 4

    .line 323
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGrabbing:Z

    .line 324
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGrabbing:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 328
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->resetPressedState()V

    if-eqz p1, :cond_1

    .line 330
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    .line 331
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    const-wide/high16 v0, 0x4032000000000000L    # 18.0

    .line 332
    iput-wide v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseSensitivity:D

    return-void

    .line 336
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMenuMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    .line 337
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentJoystickDirection:I

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->sendDirectionalKeycode(IZLnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;)V

    .line 339
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->windowWidth:I

    int-to-float p1, p1

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->windowHeight:I

    int-to-float v2, v2

    div-float/2addr v2, v0

    invoke-static {p1, v2}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    .line 340
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    div-int/lit8 p1, p1, 0x2

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    div-int/lit8 v0, v0, 0x2

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->placePointerView(II)V

    .line 341
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/high16 p1, 0x41980000    # 19.0f

    .line 343
    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float v0, v0, p1

    float-to-double v0, v0

    iget-wide v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mSensitivityFactor:D

    div-double/2addr v0, v2

    iput-wide v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMouseSensitivity:D

    return-void
.end method

.method public reloadGamepadMaps()V
    .locals 2

    .line 139
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->resetPressedState()V

    .line 140
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMenuMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->resetPressedState()V

    .line 141
    :cond_1
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->load()V

    .line 142
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMapProvider:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;->getGameMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    .line 143
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMapProvider:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;->getMenuMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMenuMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    .line 144
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mGameMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mCurrentMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    .line 146
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    xor-int/lit8 v1, v0, 0x1

    .line 147
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->isGrabbing:Z

    .line 148
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->onGrabState(Z)V

    return-void
.end method

.method public removeSelf()V
    .locals 2

    const/4 v0, 0x1

    .line 464
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mRemoved:Z

    .line 465
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mMapProvider:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;

    invoke-interface {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;->detachGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    .line 466
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 467
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->mPointerImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public updateJoysticks()V
    .locals 0

    .line 152
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->updateDirectionalJoystick()V

    .line 153
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->updateMouseJoystick()V

    return-void
.end method
