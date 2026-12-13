.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;
.super Ljava/lang/Object;
.source "ControlInterface.java"


# direct methods
.method public static $default$applySize(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;
    .locals 4
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 192
    const-string v0, "${right}"

    const-string v1, "(${screen_width} - ${width})"

    .line 193
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "${bottom}"

    const-string v1, "(${screen_height} - ${height})"

    .line 194
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "(px("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 195
    invoke-interface {p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v2

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->pxToDp(F)F

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ") /"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTONSIZE:F

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " * ${preferred_scale})"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "${height}"

    invoke-virtual {p1, v3, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 196
    invoke-interface {p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p2

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result p2

    invoke-static {p2}, Lnet/kdt/pojavlaunch/Tools;->pxToDp(F)F

    move-result p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p2, ") / "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTONSIZE:F

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "${width}"

    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static $default$canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z
    .locals 8
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 216
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->getSnapDistance()F

    move-result v0

    const/4 v1, 0x0

    if-ne p1, p0, :cond_0

    return v1

    .line 220
    :cond_0
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getX()F

    move-result v2

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 221
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getY()F

    move-result v3

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    add-float/2addr v3, v5

    .line 222
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getX()F

    move-result v5

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 223
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getY()F

    move-result v6

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v4

    add-float/2addr v6, v7

    .line 219
    invoke-static {v2, v3, v5, v6}, Lnet/kdt/pojavlaunch/utils/MathUtils;->dist(FFFF)F

    move-result v2

    .line 224
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v4

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    add-float/2addr v3, v5

    .line 225
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v4

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    add-float/2addr p1, v5

    .line 224
    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    add-float/2addr p1, v0

    cmpl-float p1, v2, p1

    if-gtz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static $default$computeCornerRadius(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)F
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 204
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v0

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr p1, v1

    mul-float v0, v0, p1

    return v0
.end method

.method public static $default$generateDynamicX(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)Ljava/lang/String;
    .locals 3
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 151
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr v0, p1

    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    .line 152
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v1

    add-float/2addr p1, v1

    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " * ${screen_width} - ${width}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 154
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " * ${screen_width}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static $default$generateDynamicY(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)Ljava/lang/String;
    .locals 3
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 165
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr v0, p1

    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_0

    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v1

    add-float/2addr p1, v1

    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " * ${screen_height} - ${height}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 168
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget v1, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-float v1, v1

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, " * ${screen_height}"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static $default$getControlLayoutParent(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;
    .locals 1
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 72
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    return-object v0
.end method

.method public static $default$injectBehaviors(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 0
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 298
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->injectProperties()V

    .line 299
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->injectTouchEventBehavior()V

    .line 300
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->injectLayoutParamBehavior()V

    .line 301
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->injectGrabListenerBehavior()V

    return-void
.end method

.method public static $default$injectGrabListenerBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 308
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    .line 309
    const-class v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-virtual {v0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to inject grab listener behavior !"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 314
    :cond_0
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$1;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method public static $default$injectLayoutParamBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 386
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method

.method public static $default$injectProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 331
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$$ExternalSyntheticLambda1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static $default$injectTouchEventBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 338
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;

    invoke-direct {v1, p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$2;-><init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public static $default$onGrabState(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Z)V
    .locals 1
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 67
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getModifiable()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 68
    :cond_0
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInGame:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_2

    :cond_1
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->displayInMenu:Z

    if-eqz v0, :cond_3

    if-nez p1, :cond_3

    :cond_2
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object p1

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->areControlVisible()Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setVisible(Z)V

    return-void
.end method

.method public static $default$onLongClick(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Landroid/view/View;)Z
    .locals 0
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 399
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object p1

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getModifiable()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 400
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object p1

    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->editControlButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    .line 401
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object p1

    iget-object p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->mActionRow:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    invoke-virtual {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->setFollowedButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method public static $default$preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 80
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v0

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getLayoutScale()F

    move-result v1

    div-float/2addr v0, v1

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTONSIZE:F

    mul-float v0, v0, v1

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setWidth(F)V

    .line 81
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v0

    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getLayoutScale()F

    move-result p2

    div-float/2addr v0, p2

    sget p2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTONSIZE:F

    mul-float v0, v0, p2

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setHeight(F)V

    const/4 p2, -0x2

    .line 84
    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->containsKeycode(I)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, -0x5

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->containsKeycode(I)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isHideable:Z

    return-object p1
.end method

.method public static $default$regenerateDynamicCoordinates(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 176
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getX()F

    move-result v1

    invoke-interface {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->generateDynamicX(F)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 177
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v1

    invoke-interface {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->generateDynamicY(F)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 178
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->updateProperties()V

    return-void
.end method

.method public static $default$setBackground(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 4
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 114
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    instance-of v0, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_0

    .line 115
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    .line 116
    :cond_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 117
    :goto_0
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    iget v1, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->bgColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 118
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    iget v1, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v2

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getLayoutScale()F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    mul-float v1, v1, v2

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v1

    float-to-int v1, v1

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v2

    iget v2, v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeColor:I

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 119
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    iget v1, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->cornerRadius:F

    invoke-interface {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->computeCornerRadius(F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 121
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static $default$setDynamicX(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 130
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iput-object p1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 131
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v1, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->insertDynamicPos(Ljava/lang/String;)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setX(F)V

    return-void
.end method

.method public static $default$setDynamicY(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 140
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iput-object p1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 141
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v1, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->insertDynamicPos(Ljava/lang/String;)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setY(F)V

    return-void
.end method

.method public static $default$setProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 1
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 0
    const/4 v0, 0x1

    .line 38
    invoke-interface {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V

    return-void
.end method

.method public static $default$setProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 0
    if-eqz p2, :cond_0

    .line 97
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p2

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->insertDynamicPos(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setX(F)V

    .line 98
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p2

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->insertDynamicPos(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setY(F)V

    .line 102
    :cond_0
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-nez p2, :cond_1

    .line 104
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v1

    float-to-int v1, v1

    invoke-direct {p2, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 105
    :cond_1
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v0

    float-to-int v0, v0

    iput v0, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 106
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result p1

    float-to-int p1, p1

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 107
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public static $default$setVisible(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Z)V
    .locals 1
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 54
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isHideable:Z

    if-eqz v0, :cond_1

    .line 55
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public static $default$snapAndAlign(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;FF)V
    .locals 16
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 0
    move-object/from16 v0, p0

    move/from16 v1, p2

    .line 239
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->getSnapDistance()F

    move-result v2

    .line 240
    invoke-interface/range {p0 .. p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->generateDynamicX(F)Ljava/lang/String;

    move-result-object v3

    .line 241
    invoke-interface {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->generateDynamicY(F)Ljava/lang/String;

    move-result-object v4

    .line 243
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    move/from16 v6, p1

    invoke-virtual {v5, v6}, Landroid/view/View;->setX(F)V

    .line 244
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/view/View;->setY(F)V

    .line 246
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getButtonChildren()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 248
    invoke-interface {v0, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_0

    .line 251
    :cond_0
    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/View;->getY()F

    move-result v6

    .line 252
    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v6

    .line 253
    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v8

    invoke-virtual {v8}, Landroid/view/View;->getX()F

    move-result v8

    .line 254
    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getWidth()I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v9, v8

    .line 256
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getY()F

    move-result v10

    .line 257
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getY()F

    move-result v11

    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v12

    invoke-virtual {v12}, Landroid/view/View;->getHeight()I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v11, v12

    .line 258
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v12

    invoke-virtual {v12}, Landroid/view/View;->getX()F

    move-result v12

    .line 259
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v13

    invoke-virtual {v13}, Landroid/view/View;->getX()F

    move-result v13

    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/View;->getWidth()I

    move-result v14

    int-to-float v14, v14

    add-float/2addr v13, v14

    sub-float v14, v10, v7

    .line 262
    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    const-string v15, " + ${margin}"

    move-object/from16 p1, v1

    const-string v1, " + ${height}"

    cmpg-float v14, v14, v2

    if-gez v14, :cond_1

    .line 263
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v14

    iget-object v14, v14, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-interface {v0, v14, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v1, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    sub-float v14, v6, v11

    .line 264
    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    cmpg-float v14, v14, v2

    if-gez v14, :cond_2

    .line 265
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v14

    iget-object v14, v14, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-interface {v0, v14, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " - ${height} - ${margin}"

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 267
    :cond_2
    :goto_1
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v14

    invoke-virtual {v14}, Landroid/view/View;->getY()F

    move-result v14

    invoke-interface {v0, v14}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->generateDynamicY(F)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v4, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    move-object/from16 p2, v4

    const-string v4, " + ${width}"

    if-nez v14, :cond_4

    sub-float v14, v8, v12

    .line 268
    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    cmpg-float v14, v14, v2

    if-gez v14, :cond_3

    .line 269
    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v3

    iget-object v3, v3, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-interface {v0, v3, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    sub-float v14, v9, v13

    .line 270
    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    cmpg-float v14, v14, v2

    if-gez v14, :cond_4

    .line 271
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v14

    iget-object v14, v14, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-interface {v0, v14, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v4, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, " - ${width}"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_4
    :goto_2
    sub-float/2addr v8, v13

    .line 275
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v2

    if-gez v8, :cond_5

    .line 276
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v4

    iget-object v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-interface {v0, v4, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " - ${width} - ${margin}"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_5
    sub-float/2addr v12, v9

    .line 277
    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpg-float v8, v8, v2

    if-gez v8, :cond_6

    .line 278
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v8

    iget-object v8, v8, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-interface {v0, v8, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v4, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 280
    :cond_6
    :goto_3
    invoke-interface/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getX()F

    move-result v4

    invoke-interface {v0, v4}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->generateDynamicX(F)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    sub-float/2addr v6, v10

    .line 281
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v2

    if-gez v4, :cond_7

    .line 282
    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-interface {v0, v1, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v1

    :goto_4
    move-object v4, v1

    goto :goto_5

    :cond_7
    sub-float/2addr v7, v11

    .line 283
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpg-float v4, v4, v2

    if-gez v4, :cond_8

    .line 284
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v6

    iget-object v6, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-interface {v0, v6, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0, v1, v5}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " - ${height}"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_8
    move-object/from16 v4, p2

    :goto_5
    move-object/from16 v1, p1

    goto/16 :goto_0

    .line 290
    :cond_9
    invoke-interface {v0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setDynamicX(Ljava/lang/String;)V

    .line 291
    invoke-interface {v0, v4}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setDynamicY(Ljava/lang/String;)V

    return-void
.end method

.method public static $default$updateProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 1
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 90
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    invoke-interface {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method public static synthetic $private$lambda$injectLayoutParamBehavior$1(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Landroid/view/View;IIIIIIII)V
    .locals 0
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 387
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    sub-int/2addr p4, p2

    int-to-float p2, p4

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setWidth(F)V

    .line 388
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    sub-int/2addr p5, p3

    int-to-float p2, p5

    invoke-virtual {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setHeight(F)V

    .line 389
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->setBackground()V

    .line 392
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p1

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getX()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setX(F)V

    .line 393
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p1

    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getY()F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setY(F)V

    return-void
.end method

.method public static synthetic $private$lambda$injectProperties$0(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 331
    invoke-interface {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationZ(F)V

    return-void
.end method

.method public static getMarginDistance()F
    .locals 1

    .line 0
    const/high16 v0, 0x40000000    # 2.0f

    .line 412
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    return v0
.end method

.method public static getSnapDistance()F
    .locals 1

    .line 0
    const/high16 v0, 0x40c00000    # 6.0f

    .line 408
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    return v0
.end method
