.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;
.super Landroid/view/View;
.source "Touchpad.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/GrabListener;
.implements Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field private mDisplayState:Z

.field private mMousePointerDrawable:Landroid/graphics/drawable/Drawable;

.field private mMouseX:F

.field private mMouseY:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 32
    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 37
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->init()V

    return-void
.end method

.method private _disable()V
    .locals 1

    const/16 v0, 0x8

    .line 48
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->setVisibility(I)V

    return-void
.end method

.method private _enable()V
    .locals 3

    const/4 v0, 0x0

    .line 42
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->setVisibility(I)V

    .line 43
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p0, v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->placeMouseAt(FF)V

    return-void
.end method

.method private init()V
    .locals 4

    .line 87
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x7f080087

    invoke-static {v0, v2, v1}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMousePointerDrawable:Landroid/graphics/drawable/Drawable;

    const/high16 v1, 0x42100000    # 36.0f

    .line 91
    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESCALE:F

    mul-float v2, v2, v1

    float-to-int v1, v2

    const/high16 v2, 0x42580000    # 54.0f

    sget v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESCALE:F

    mul-float v3, v3, v2

    float-to-int v2, v3

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 96
    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->setFocusable(Z)V

    .line 97
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 98
    invoke-static {p0, v3}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;Z)V

    .line 102
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->disable()V

    .line 103
    iput-boolean v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    return-void
.end method

.method private sendMousePosition()V
    .locals 3

    .line 68
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseX:F

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float v0, v0, v1

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseY:F

    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    mul-float v1, v1, v2

    invoke-static {v0, v1}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    return-void
.end method

.method private updateGrabState(Z)V
    .locals 1

    if-nez p1, :cond_1

    .line 112
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->_enable()V

    .line 113
    :cond_0
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->_disable()V

    goto :goto_0

    .line 115
    :cond_1
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->getVisibility()I

    move-result p1

    const/16 v0, 0x8

    if-eq p1, v0, :cond_2

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->_disable()V

    :cond_2
    :goto_0
    return-void
.end method

.method private updateMousePosition()V
    .locals 0

    .line 72
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->sendMousePosition()V

    .line 76
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->invalidate()V

    return-void
.end method


# virtual methods
.method public applyMotionVector(FF)V
    .locals 3

    .line 126
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    if-eqz v0, :cond_0

    .line 127
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseX:F

    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESPEED:F

    mul-float p1, p1, v2

    add-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseX:F

    .line 128
    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->currentDisplayMetrics:Landroid/util/DisplayMetrics;

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p1, p1

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseY:F

    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESPEED:F

    mul-float p2, p2, v2

    add-float/2addr v1, p2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseY:F

    .line 129
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->updateMousePosition()V

    :cond_0
    return-void
.end method

.method public synthetic applyMotionVector([F)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad$-CC;->$default$applyMotionVector(Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;[F)V

    return-void
.end method

.method public disable()V
    .locals 1

    .line 143
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 144
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    .line 145
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->_disable()V

    return-void
.end method

.method public enable(Z)V
    .locals 1

    .line 135
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 136
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    if-eqz p1, :cond_1

    .line 137
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result p1

    if-eqz p1, :cond_1

    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    if-eqz p1, :cond_1

    return-void

    .line 138
    :cond_1
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->_enable()V

    return-void
.end method

.method public getDisplayState()Z
    .locals 1

    .line 121
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    return v0
.end method

.method synthetic lambda$onGrabState$0$net-kdt-pojavlaunch-customcontrols-mouse-Touchpad(Z)V
    .locals 0

    .line 108
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->updateGrabState(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 81
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseX:F

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseY:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 82
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMousePointerDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onGrabState(Z)V
    .locals 1

    .line 108
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;Z)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public placeMouseAt(FF)V
    .locals 0

    .line 62
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseX:F

    .line 63
    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mMouseY:F

    .line 64
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->updateMousePosition()V

    return-void
.end method

.method public switchState()Z
    .locals 1

    .line 53
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    .line 54
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    if-nez v0, :cond_1

    .line 55
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->_enable()V

    goto :goto_0

    .line 56
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->_disable()V

    .line 58
    :cond_1
    :goto_0
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->mDisplayState:Z

    return v0
.end method
