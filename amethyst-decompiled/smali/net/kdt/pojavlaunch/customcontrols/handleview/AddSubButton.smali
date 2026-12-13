.class public Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;
.super Landroid/widget/Button;
.source "AddSubButton.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;


# instance fields
.field private mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 25
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 17
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 25
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 18
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->init()V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 1

    const v0, 0x7f10007a

    .line 21
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->setText(I)V

    .line 22
    invoke-virtual {p0, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onClick()V
    .locals 3

    .line 39
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    instance-of v1, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    if-eqz v1, :cond_0

    .line 40
    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>()V

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addSubButton(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    :cond_0
    return-void
.end method

.method public synthetic onClick(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface$-CC;->$default$onClick(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;Landroid/view/View;)V

    return-void
.end method

.method public setFollowedView(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    return-void
.end method

.method public shouldBeVisible()Z
    .locals 1

    .line 29
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/AddSubButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    if-eqz v0, :cond_0

    instance-of v0, v0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlDrawer;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
