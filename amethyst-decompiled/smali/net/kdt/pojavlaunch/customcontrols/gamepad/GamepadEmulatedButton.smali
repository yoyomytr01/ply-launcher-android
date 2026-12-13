.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;
.super Ljava/lang/Object;
.source "GamepadEmulatedButton.java"


# instance fields
.field public keycodes:[S

.field protected mIsDown:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->mIsDown:Z

    return-void
.end method


# virtual methods
.method protected onDownStateChanged(Z)V
    .locals 1

    .line 31
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->mIsDown:Z

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->sendInput([SZ)V

    return-void
.end method

.method public resetButtonState()V
    .locals 2

    .line 26
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->mIsDown:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->sendInput([SZ)V

    .line 27
    :cond_0
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->mIsDown:Z

    return-void
.end method

.method public update(Landroid/view/KeyEvent;)V
    .locals 0

    .line 14
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 15
    :goto_0
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->update(Z)V

    return-void
.end method

.method public update(Z)V
    .locals 1

    .line 19
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->mIsDown:Z

    if-eq p1, v0, :cond_0

    .line 20
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->mIsDown:Z

    .line 21
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->onDownStateChanged(Z)V

    :cond_0
    return-void
.end method
