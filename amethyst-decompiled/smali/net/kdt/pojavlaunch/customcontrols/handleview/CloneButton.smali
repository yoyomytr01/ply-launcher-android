.class public Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;
.super Landroid/widget/Button;
.source "CloneButton.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;


# instance fields
.field private mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 15
    invoke-direct {p0, p1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 24
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 15
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 24
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    .line 16
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->init()V

    return-void
.end method


# virtual methods
.method public init()V
    .locals 1

    .line 19
    invoke-virtual {p0, p0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x1

    .line 20
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->setAllCaps(Z)V

    const v0, 0x7f1000b9

    .line 21
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->setText(I)V

    return-void
.end method

.method public onClick()V
    .locals 1

    .line 38
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    if-nez v0, :cond_0

    return-void

    .line 40
    :cond_0
    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->cloneButton()V

    .line 41
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->removeEditWindow()V

    return-void
.end method

.method public synthetic onClick(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface$-CC;->$default$onClick(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionButtonInterface;Landroid/view/View;)V

    return-void
.end method

.method public setFollowedView(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    return-void
.end method

.method public shouldBeVisible()Z
    .locals 1

    .line 28
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/CloneButton;->mCurrentlySelectedButton:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
