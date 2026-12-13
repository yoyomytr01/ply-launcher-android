.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;
.super Ljava/lang/Object;
.source "GamepadJoystick.java"


# static fields
.field public static final DIRECTION_EAST:I = 0x0

.field public static final DIRECTION_NONE:I = -0x1

.field public static final DIRECTION_NORTH:I = 0x2

.field public static final DIRECTION_NORTH_EAST:I = 0x1

.field public static final DIRECTION_NORTH_WEST:I = 0x3

.field public static final DIRECTION_SOUTH:I = 0x6

.field public static final DIRECTION_SOUTH_EAST:I = 0x7

.field public static final DIRECTION_SOUTH_WEST:I = 0x5

.field public static final DIRECTION_WEST:I = 0x4


# instance fields
.field private final mHorizontalAxis:I

.field private mHorizontalAxisValue:F

.field private final mInputDevice:Landroid/view/InputDevice;

.field private final mVerticalAxis:I

.field private mVerticalAxisValue:F


# direct methods
.method public constructor <init>(IILandroid/view/InputDevice;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 30
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mVerticalAxisValue:F

    .line 31
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mHorizontalAxisValue:F

    .line 34
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mHorizontalAxis:I

    .line 35
    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mVerticalAxis:I

    .line 36
    iput-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mInputDevice:Landroid/view/InputDevice;

    return-void
.end method

.method public static isJoystickEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 70
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getSource()I

    move-result v0

    const v1, 0x1000010

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    .line 71
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getAction()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method


# virtual methods
.method public getAngleDegree()D
    .locals 5

    .line 48
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getAngleRadian()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_0

    const-wide v2, 0x4076800000000000L    # 360.0

    add-double/2addr v0, v2

    :cond_0
    return-wide v0
.end method

.method public getAngleRadian()D
    .locals 4

    .line 42
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getVerticalAxis()F

    move-result v0

    float-to-double v0, v0

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getHorizontalAxis()F

    move-result v2

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    neg-double v0, v0

    return-wide v0
.end method

.method public getHeightDirection()I
    .locals 5

    .line 76
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getMagnitude()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    const/4 v0, -0x1

    return v0

    .line 77
    :cond_0
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->getAngleDegree()D

    move-result-wide v0

    const-wide v2, 0x4036800000000000L    # 22.5

    add-double/2addr v0, v2

    const-wide v2, 0x4046800000000000L    # 45.0

    div-double/2addr v0, v2

    double-to-int v0, v0

    rem-int/lit8 v0, v0, 0x8

    return v0
.end method

.method public getHorizontalAxis()F
    .locals 1

    .line 66
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mHorizontalAxisValue:F

    return v0
.end method

.method public getMagnitude()D
    .locals 3

    .line 55
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mHorizontalAxisValue:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 56
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mVerticalAxisValue:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/4 v2, 0x0

    .line 58
    invoke-static {v2, v2, v0, v1}, Lnet/kdt/pojavlaunch/utils/MathUtils;->dist(FFFF)F

    move-result v0

    float-to-double v0, v0

    return-wide v0
.end method

.method public getVerticalAxis()F
    .locals 1

    .line 62
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mVerticalAxisValue:F

    return v0
.end method

.method public setXAxisValue(F)V
    .locals 0

    .line 83
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mHorizontalAxisValue:F

    return-void
.end method

.method public setYAxisValue(F)V
    .locals 0

    .line 87
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadJoystick;->mVerticalAxisValue:F

    return-void
.end method
