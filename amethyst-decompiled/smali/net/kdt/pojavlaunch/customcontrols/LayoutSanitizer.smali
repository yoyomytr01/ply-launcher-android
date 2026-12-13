.class public Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;
.super Ljava/lang/Object;
.source "LayoutSanitizer.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getControlData(Ljava/lang/Object;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;
    .locals 1

    .line 20
    instance-of v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    if-eqz v0, :cond_0

    .line 21
    check-cast p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    return-object p0

    .line 22
    :cond_0
    instance-of v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    if-eqz v0, :cond_1

    .line 23
    check-cast p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    return-object p0

    .line 24
    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    const-string v0, "Encountered wrong type during ControlData sanitization"

    invoke-direct {p0, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static isInvalidFormula(Ljava/lang/String;)Z
    .locals 1

    .line 10
    const-string v0, "Infinity"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method private static isSaneData(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)Z
    .locals 3

    .line 14
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_0

    goto :goto_0

    .line 15
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;->isInvalidFormula(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;->isInvalidFormula(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method public static sanitizeLayout(Lnet/kdt/pojavlaunch/customcontrols/CustomControls;)Z
    .locals 3

    .line 47
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;->sanitizeList(Ljava/util/List;)Z

    move-result v0

    .line 48
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    invoke-static {v1}, Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;->sanitizeList(Ljava/util/List;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 49
    :cond_0
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mJoystickDataList:Ljava/util/List;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;->sanitizeList(Ljava/util/List;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v2, v0

    :goto_0
    return v2
.end method

.method private static sanitizeList(Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)Z"
        }
    .end annotation

    .line 29
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    .line 30
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 31
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;->getControlData(Ljava/lang/Object;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    .line 32
    invoke-static {v1}, Lnet/kdt/pojavlaunch/customcontrols/LayoutSanitizer;->isSaneData(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 34
    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method
