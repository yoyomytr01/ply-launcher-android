.class public Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;
.super Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;
.source "ControlSubButton.java"


# instance fields
.field public final parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 19
    iput-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    .line 20
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->filterProperties()V

    return-void
.end method

.method private filterProperties()V
    .locals 2

    .line 24
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    if-eq v0, v1, :cond_0

    .line 25
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v1

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setHeight(F)V

    .line 26
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v1

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setWidth(F)V

    .line 29
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V

    return-void
.end method


# virtual methods
.method public cloneButton()V
    .locals 3

    .line 68
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 69
    const-string v1, "0.5 * ${screen_width}"

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 70
    const-string v1, "0.5 * ${screen_height}"

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 71
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    invoke-virtual {v1, v2, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addSubButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method public loadEditValues(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V
    .locals 2

    .line 94
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    invoke-virtual {p1, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->loadSubButtonValues(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;)V

    return-void
.end method

.method public onGrabState(Z)V
    .locals 0

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 55
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getModifiable()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 61
    invoke-virtual {p0, p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->onLongClick(Landroid/view/View;)Z

    :cond_1
    return v0

    .line 56
    :cond_2
    :goto_0
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public removeButton()V
    .locals 2

    .line 76
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 77
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 78
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 80
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->syncButtons()V

    .line 82
    invoke-super {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->removeButton()V

    return-void
.end method

.method public setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 2

    .line 45
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    if-eq v0, v1, :cond_0

    .line 46
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 47
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v0

    float-to-int v0, v0

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 49
    :cond_0
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public setVisible(Z)V
    .locals 0

    return-void
.end method

.method public snapAndAlign(FF)V
    .locals 2

    .line 87
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->parentDrawer:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    if-ne v0, v1, :cond_0

    .line 88
    invoke-super {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->snapAndAlign(FF)V

    :cond_0
    return-void
.end method
