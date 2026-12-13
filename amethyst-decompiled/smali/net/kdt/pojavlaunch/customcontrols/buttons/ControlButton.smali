.class public Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;
.super Landroid/widget/TextView;
.source "ControlButton.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;


# instance fields
.field private mComputedRadius:F

.field private final mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

.field protected mIsPointerOutOfBounds:Z

.field protected mIsToggled:Z

.field protected mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

.field private final mRectPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 1

    .line 44
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 33
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mRectPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsToggled:Z

    .line 41
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsPointerOutOfBounds:Z

    .line 45
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    const/16 v0, 0x11

    .line 46
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setGravity(I)V

    .line 47
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTON_ALL_CAPS:Z

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setAllCaps(Z)V

    const/4 v0, -0x1

    .line 48
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setTextColor(I)V

    const/4 v0, 0x4

    .line 49
    invoke-virtual {p0, v0, v0, v0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setPadding(IIII)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 50
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setTextSize(F)V

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 56
    invoke-virtual {p0, p2, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 58
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->injectBehaviors()V

    return-void
.end method

.method private sendSpecialKey(IZ)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    .line 253
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f10009e

    invoke-static {p1, p2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :pswitch_0
    if-eqz p2, :cond_0

    .line 209
    invoke-static {}, Lnet/kdt/pojavlaunch/MainActivity;->switchKeyboardState()V

    goto :goto_0

    :pswitch_1
    if-eqz p2, :cond_0

    .line 213
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object p1

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->toggleControlVisible()V

    goto :goto_0

    :pswitch_2
    const/4 p1, 0x0

    .line 221
    invoke-static {p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    goto :goto_0

    .line 229
    :pswitch_3
    invoke-static {v1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    goto :goto_0

    :pswitch_4
    if-eqz p2, :cond_0

    .line 217
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lnet/kdt/pojavlaunch/MainActivity;->toggleMouse(Landroid/content/Context;)V

    goto :goto_0

    :pswitch_5
    const/4 p1, 0x2

    .line 225
    invoke-static {p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    goto :goto_0

    :pswitch_6
    if-nez p2, :cond_0

    const/high16 p1, -0x40800000    # -1.0f

    .line 237
    invoke-static {v0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendScroll(FF)V

    goto :goto_0

    :pswitch_7
    if-nez p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 233
    invoke-static {v0, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendScroll(FF)V

    goto :goto_0

    .line 241
    :pswitch_8
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mControlLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->notifyAppMenu()V

    goto :goto_0

    :pswitch_9
    const/4 p1, 0x3

    .line 245
    invoke-static {p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    goto :goto_0

    :pswitch_a
    const/4 p1, 0x4

    .line 249
    invoke-static {p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendMouseButton(IZ)V

    :cond_0
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch -0xb
        :pswitch_a
        :pswitch_9
        :pswitch_8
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


# virtual methods
.method public synthetic applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$applySize(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z

    move-result p1

    return p1
.end method

.method public cloneButton()V
    .locals 2

    .line 101
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 102
    const-string v1, "0.5 * ${screen_width}"

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 103
    const-string v1, "0.5 * ${screen_height}"

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 104
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addControlButton(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method public synthetic computeCornerRadius(F)F
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$computeCornerRadius(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)F

    move-result p1

    return p1
.end method

.method public synthetic generateDynamicX(F)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$generateDynamicX(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic generateDynamicY(F)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$generateDynamicY(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;
    .locals 1

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$getControlLayoutParent(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    return-object v0
.end method

.method public getControlView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;
    .locals 1

    .line 65
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    return-object v0
.end method

.method public hasOverlappingRendering()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public synthetic injectBehaviors()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectBehaviors(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic injectGrabListenerBehavior()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectGrabListenerBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic injectLayoutParamBehavior()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectLayoutParamBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic injectProperties()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic injectTouchEventBehavior()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectTouchEventBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public loadEditValues(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V
    .locals 1

    .line 96
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->loadValues(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 89
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 90
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsToggled:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->isActivated()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 91
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget v7, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mComputedRadius:F

    iget-object v8, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mRectPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    move v6, v7

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method public synthetic onGrabState(Z)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$onGrabState(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Z)V

    return-void
.end method

.method public synthetic onLongClick(Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$onLongClick(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 117
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    const/4 v2, 0x0

    if-eq v0, v1, :cond_6

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    const/4 v3, 0x3

    if-eq v0, v3, :cond_6

    const/4 v3, 0x5

    if-eq v0, v3, :cond_9

    const/4 v1, 0x6

    if-eq v0, v1, :cond_6

    return v2

    .line 120
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->passThruEnabled:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 121
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getGameSurface()Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 122
    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 126
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-gtz v0, :cond_4

    .line 127
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getBottom()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_2

    goto :goto_0

    .line 140
    :cond_2
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsPointerOutOfBounds:Z

    if-eqz v0, :cond_3

    .line 141
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 143
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isSwipeable:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    if-nez v0, :cond_3

    .line 144
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->sendKeyPresses(Z)V

    .line 147
    :cond_3
    iput-boolean v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsPointerOutOfBounds:Z

    goto :goto_1

    .line 128
    :cond_4
    :goto_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isSwipeable:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsPointerOutOfBounds:Z

    if-nez v0, :cond_5

    .line 130
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->triggerToggle()Z

    move-result v0

    if-nez v0, :cond_5

    .line 131
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->sendKeyPresses(Z)V

    .line 134
    :cond_5
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsPointerOutOfBounds:Z

    .line 135
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)V

    goto :goto_1

    .line 160
    :cond_6
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->passThruEnabled:Z

    if-eqz v0, :cond_7

    .line 161
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getGameSurface()Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 162
    invoke-virtual {v0, p1}, Landroid/view/View;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    .line 164
    :cond_7
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsPointerOutOfBounds:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->onTouch(Landroid/view/View;Landroid/view/MotionEvent;)V

    .line 165
    :cond_8
    iput-boolean v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsPointerOutOfBounds:Z

    .line 167
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->triggerToggle()Z

    move-result v0

    if-nez v0, :cond_a

    .line 168
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->sendKeyPresses(Z)V

    goto :goto_1

    .line 152
    :cond_9
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    if-nez v0, :cond_a

    .line 153
    invoke-virtual {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->sendKeyPresses(Z)V

    .line 176
    :cond_a
    :goto_1
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public synthetic preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;
    .locals 0

    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    return-object p1
.end method

.method public synthetic regenerateDynamicCoordinates()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$regenerateDynamicCoordinates(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public removeButton()V
    .locals 2

    .line 109
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getLayout()Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 110
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public sendKeyPresses(Z)V
    .locals 6

    .line 194
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setActivated(Z)V

    .line 195
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget v3, v0, v2

    if-ltz v3, :cond_0

    .line 197
    invoke-static {v3}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->getLwjglChar(I)C

    move-result v4

    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v5

    invoke-static {v3, v4, v5, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(ICIZ)V

    .line 198
    invoke-static {v3, p1}, Lorg/lwjgl/glfw/CallbackBridge;->setModifiers(IZ)V

    goto :goto_1

    .line 200
    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "sendSpecialKey("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "punjabilauncher"

    invoke-static {v5, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    invoke-direct {p0, v3, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->sendSpecialKey(IZ)V

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public synthetic setBackground()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setBackground(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic setDynamicX(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setDynamicX(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic setDynamicY(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setDynamicY(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method public setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V
    .locals 3

    .line 69
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 70
    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V

    .line 71
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget p2, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->cornerRadius:F

    invoke-static {p0, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$computeCornerRadius(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)F

    move-result p2

    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mComputedRadius:F

    .line 73
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-boolean p2, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    if-eqz p2, :cond_0

    .line 75
    new-instance p2, Landroid/util/TypedValue;

    invoke-direct {p2}, Landroid/util/TypedValue;-><init>()V

    .line 76
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    const v1, 0x7f040087

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p2, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 77
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mRectPaint:Landroid/graphics/Paint;

    iget p2, p2, Landroid/util/TypedValue;->data:I

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 78
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mRectPaint:Landroid/graphics/Paint;

    const/16 v0, 0x80

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_0

    .line 80
    :cond_0
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mRectPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 81
    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mRectPaint:Landroid/graphics/Paint;

    const/16 v0, 0x3c

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 84
    :goto_0
    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public synthetic setVisible(Z)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setVisible(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Z)V

    return-void
.end method

.method public synthetic snapAndAlign(FF)V
    .locals 0

    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$snapAndAlign(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;FF)V

    return-void
.end method

.method public triggerToggle()Z
    .locals 2

    .line 184
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    if-eqz v0, :cond_0

    .line 185
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsToggled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsToggled:Z

    .line 186
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->invalidate()V

    .line 187
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->mIsToggled:Z

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->sendKeyPresses(Z)V

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public synthetic updateProperties()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$updateProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method
