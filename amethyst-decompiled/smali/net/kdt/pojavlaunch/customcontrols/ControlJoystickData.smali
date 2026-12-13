.class public Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;
.super Lnet/kdt/pojavlaunch/customcontrols/ControlData;
.source "ControlJoystickData.java"


# instance fields
.field public absolute:Z

.field public forwardLock:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>()V

    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->forwardLock:Z

    .line 11
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->absolute:Z

    return-void
.end method

.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V
    .locals 1

    .line 18
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->forwardLock:Z

    .line 11
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->absolute:Z

    .line 19
    iget-boolean v0, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->forwardLock:Z

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->forwardLock:Z

    .line 20
    iget-boolean p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->absolute:Z

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->absolute:Z

    return-void
.end method
