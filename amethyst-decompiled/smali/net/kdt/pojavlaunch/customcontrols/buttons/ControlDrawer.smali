.class public Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;
.super Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;
.source "ControlDrawer.java"


# instance fields
.field public areButtonsVisible:Z

.field public final buttons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;",
            ">;"
        }
    .end annotation
.end field

.field public final drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

.field public final parentLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V
    .locals 2

    .line 29
    iget-object v0, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p2, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    .line 32
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->parentLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    .line 33
    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    .line 34
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getModifiable()Z

    move-result p1

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->areButtonsVisible:Z

    return-void
.end method

.method private alignButtons()V
    .locals 6

    .line 62
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 63
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    if-ne v0, v1, :cond_1

    return-void

    .line 64
    :cond_1
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->getMarginDistance()F

    move-result v0

    float-to-int v0, v0

    const/4 v1, 0x0

    .line 66
    :goto_0
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_6

    .line 67
    sget-object v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer$1;->$SwitchMap$net$kdt$pojavlaunch$customcontrols$ControlDrawerData$Orientation:[I

    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v3, v3, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    invoke-virtual {v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x1

    if-eq v2, v3, :cond_5

    const/4 v3, 0x2

    if-eq v2, v3, :cond_4

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    const/4 v3, 0x4

    if-eq v2, v3, :cond_2

    goto/16 :goto_1

    .line 84
    :cond_2
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getY()F

    move-result v3

    iget-object v4, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v4}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v4

    int-to-float v5, v0

    add-float/2addr v4, v5

    add-int/lit8 v5, v1, 0x1

    int-to-float v5, v5

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->generateDynamicY(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setDynamicY(Ljava/lang/String;)V

    .line 85
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getX()F

    move-result v3

    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->generateDynamicX(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setDynamicX(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 79
    :cond_3
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getY()F

    move-result v3

    iget-object v4, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v4}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v4

    int-to-float v5, v0

    add-float/2addr v4, v5

    add-int/lit8 v5, v1, 0x1

    int-to-float v5, v5

    mul-float v4, v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->generateDynamicY(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setDynamicY(Ljava/lang/String;)V

    .line 80
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getX()F

    move-result v3

    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->generateDynamicX(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setDynamicX(Ljava/lang/String;)V

    goto :goto_1

    .line 74
    :cond_4
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getX()F

    move-result v3

    iget-object v4, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v4}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v4

    int-to-float v5, v0

    add-float/2addr v4, v5

    add-int/lit8 v5, v1, 0x1

    int-to-float v5, v5

    mul-float v4, v4, v5

    sub-float/2addr v3, v4

    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->generateDynamicX(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setDynamicX(Ljava/lang/String;)V

    .line 75
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getY()F

    move-result v3

    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->generateDynamicY(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setDynamicY(Ljava/lang/String;)V

    goto :goto_1

    .line 69
    :cond_5
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getX()F

    move-result v3

    iget-object v4, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v4}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v4

    int-to-float v5, v0

    add-float/2addr v4, v5

    add-int/lit8 v5, v1, 0x1

    int-to-float v5, v5

    mul-float v4, v4, v5

    add-float/2addr v3, v4

    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->generateDynamicX(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setDynamicX(Ljava/lang/String;)V

    .line 70
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getY()F

    move-result v3

    invoke-virtual {p0, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->generateDynamicY(F)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->setDynamicY(Ljava/lang/String;)V

    .line 88
    :goto_1
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->updateProperties()V

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method private resizeButtons()V
    .locals 4

    .line 94
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->orientation:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    sget-object v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;->FREE:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData$Orientation;

    if-ne v0, v1, :cond_0

    goto :goto_1

    .line 95
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    .line 96
    iget-object v2, v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setWidth(F)V

    .line 97
    iget-object v2, v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v3

    invoke-virtual {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setHeight(F)V

    .line 99
    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->updateProperties()V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method private setControlButtonVisibility(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;Z)V
    .locals 0

    .line 49
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlView()Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    :goto_0
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private switchButtonVisibility()V
    .locals 3

    .line 53
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->areButtonsVisible:Z

    xor-int/lit8 v1, v0, 0x1

    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->areButtonsVisible:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    .line 55
    :goto_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;

    .line 56
    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->getControlView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public addButton(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 2

    .line 39
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->parentLayout:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-direct {v0, v1, p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->addButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;)V

    return-void
.end method

.method public addButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;)V
    .locals 1

    .line 43
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 44
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->syncButtons()V

    .line 45
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->areButtonsVisible:Z

    invoke-direct {p0, p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->setControlButtonVisibility(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;Z)V

    return-void
.end method

.method public canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z
    .locals 1

    .line 176
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 177
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->containsChild(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public cloneButton()V
    .locals 3

    .line 192
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getDrawerData()Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    move-result-object v1

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V

    .line 193
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const-string v2, "0.5 * ${screen_width}"

    iput-object v2, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 194
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const-string v2, "0.5 * ${screen_height}"

    iput-object v2, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 195
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    invoke-virtual {v1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addDrawer(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V

    return-void
.end method

.method public containsChild(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z
    .locals 2

    .line 115
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;

    if-ne v1, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public getDrawerData()Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;
    .locals 1

    .line 182
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    return-object v0
.end method

.method public loadEditValues(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V
    .locals 1

    .line 187
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->drawerData:Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->loadValues(Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 142
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getModifiable()Z

    move-result v0

    if-nez v0, :cond_1

    .line 143
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v1, 0x6

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 146
    :cond_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->switchButtonVisibility()V

    :goto_0
    return v0

    .line 152
    :cond_1
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;
    .locals 0

    .line 123
    invoke-super {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    const/4 p2, 0x1

    .line 124
    iput-boolean p2, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isHideable:Z

    return-object p1
.end method

.method public removeButton()V
    .locals 3

    .line 200
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    .line 201
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    .line 202
    invoke-virtual {v0, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->removeView(Landroid/view/View;)V

    goto :goto_0

    .line 205
    :cond_0
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getLayout()Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    move-result-object v1

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getDrawerData()Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 206
    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    .locals 0

    .line 170
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->syncButtons()V

    return-void
.end method

.method public setVisible(Z)V
    .locals 5

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-eqz p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    const/16 v2, 0x8

    .line 131
    :goto_0
    invoke-virtual {p0, v2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->setVisibility(I)V

    if-eq v2, v1, :cond_1

    .line 132
    iget-boolean v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->areButtonsVisible:Z

    if-eqz v2, :cond_4

    .line 133
    :cond_1
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->buttons:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;

    .line 134
    invoke-virtual {v3}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlSubButton;->getControlView()Landroid/view/View;

    move-result-object v3

    if-eqz p1, :cond_2

    :goto_2
    const/4 v4, 0x0

    goto :goto_3

    :cond_2
    iget-object v4, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->mProperties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-boolean v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isHideable:Z

    if-nez v4, :cond_3

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getVisibility()I

    move-result v4

    if-ne v4, v1, :cond_3

    goto :goto_2

    :cond_3
    const/16 v4, 0x8

    :goto_3
    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_4
    return-void
.end method

.method public setX(F)V
    .locals 0

    .line 158
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setX(F)V

    .line 159
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->alignButtons()V

    return-void
.end method

.method public setY(F)V
    .locals 0

    .line 164
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlButton;->setY(F)V

    .line 165
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->alignButtons()V

    return-void
.end method

.method public syncButtons()V
    .locals 0

    .line 104
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->alignButtons()V

    .line 105
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->resizeButtons()V

    return-void
.end method
