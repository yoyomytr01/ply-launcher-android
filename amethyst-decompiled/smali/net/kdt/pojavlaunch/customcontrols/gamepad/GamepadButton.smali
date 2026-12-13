.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;
.super Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;
.source "GamepadButton.java"


# instance fields
.field public isToggleable:Z

.field private mIsToggled:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 6
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;-><init>()V

    const/4 v0, 0x0

    .line 7
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->isToggleable:Z

    .line 8
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->mIsToggled:Z

    return-void
.end method


# virtual methods
.method protected onDownStateChanged(Z)V
    .locals 1

    .line 13
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->isToggleable:Z

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    return-void

    .line 15
    :cond_0
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->mIsToggled:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->mIsToggled:Z

    .line 16
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->mIsToggled:Z

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->sendInput([SZ)V

    return-void

    .line 19
    :cond_1
    invoke-super {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->onDownStateChanged(Z)V

    return-void
.end method

.method public resetButtonState()V
    .locals 2

    .line 24
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->mIsDown:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->mIsToggled:Z

    if-eqz v0, :cond_0

    .line 25
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->sendInput([SZ)V

    .line 26
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->mIsToggled:Z

    goto :goto_0

    .line 28
    :cond_0
    invoke-super {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->resetButtonState()V

    :goto_0
    return-void
.end method
