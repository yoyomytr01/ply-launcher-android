.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;
.super Ljava/lang/Object;
.source "GyroControl.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;
.implements Lnet/kdt/pojavlaunch/GrabListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;
    }
.end annotation


# static fields
.field private static final MULTI_AXIS_LOW_PASS_THRESHOLD:F = 1.3f

.field private static final ROTATION_VECTOR_WARMUP_PERIOD:I = 0x2

.field private static final SINGLE_AXIS_LOW_PASS_THRESHOLD:F = 1.13f


# instance fields
.field private final mAngleBuffer:[[F

.field private final mAngleDifference:[F

.field private final mCorrectionListener:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;

.field private final mCurrentRotation:[F

.field private mHistoryIndex:I

.field private final mPreviousRotation:[F

.field private final mSensor:Landroid/hardware/Sensor;

.field private final mSensorManager:Landroid/hardware/SensorManager;

.field private mShouldHandleEvents:Z

.field private mStoredX:F

.field private mStoredY:F

.field private mSurfaceRotation:I

.field private mSwapXY:Z

.field private mWarmup:I

.field private final mWindowManager:Landroid/view/WindowManager;

.field private xAverage:F

.field private xFactor:F

.field private xTotal:F

.field private yAverage:F

.field private yFactor:F

.field private yTotal:F


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 4

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    .line 39
    new-array v1, v0, [F

    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mPreviousRotation:[F

    .line 40
    new-array v0, v0, [F

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mCurrentRotation:[F

    const/4 v0, 0x3

    .line 41
    new-array v1, v0, [F

    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mAngleDifference:[F

    .line 46
    sget-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SMOOTHING:Z

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x2

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    new-array v2, v2, [I

    aput v0, v2, v3

    const/4 v0, 0x0

    aput v1, v2, v0

    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mAngleBuffer:[[F

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xTotal:F

    .line 49
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yTotal:F

    .line 51
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xAverage:F

    .line 52
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yAverage:F

    const/4 v1, -0x1

    .line 53
    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mHistoryIndex:I

    .line 56
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    .line 57
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    .line 60
    invoke-virtual {p1}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mWindowManager:Landroid/view/WindowManager;

    const/16 v0, -0xa

    .line 61
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSurfaceRotation:I

    .line 62
    const-string v0, "sensor"

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v1, 0xf

    .line 63
    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSensor:Landroid/hardware/Sensor;

    .line 64
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;Landroid/content/Context;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mCorrectionListener:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;

    .line 65
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->updateOrientation()V

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;)Z
    .locals 0

    .line 20
    iget-boolean p0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mShouldHandleEvents:Z

    return p0
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;)I
    .locals 0

    .line 20
    iget p0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSurfaceRotation:I

    return p0
.end method

.method static synthetic access$202(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;Z)Z
    .locals 0

    .line 20
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    return p1
.end method

.method static synthetic access$302(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F
    .locals 0

    .line 20
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    return p1
.end method

.method static synthetic access$332(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F
    .locals 1

    .line 20
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    mul-float v0, v0, p1

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    return v0
.end method

.method static synthetic access$402(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F
    .locals 0

    .line 20
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    return p1
.end method

.method static synthetic access$432(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F
    .locals 1

    .line 20
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    mul-float v0, v0, p1

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    return v0
.end method

.method private damperValue([F)V
    .locals 6

    .line 178
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mHistoryIndex:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mHistoryIndex:I

    .line 179
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mAngleBuffer:[[F

    array-length v3, v2

    const/4 v4, 0x0

    if-lt v0, v3, :cond_0

    iput v4, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mHistoryIndex:I

    .line 181
    :cond_0
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xTotal:F

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mHistoryIndex:I

    aget-object v2, v2, v3

    aget v3, v2, v1

    sub-float/2addr v0, v3

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xTotal:F

    .line 182
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yTotal:F

    const/4 v3, 0x2

    aget v5, v2, v3

    sub-float/2addr v0, v5

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yTotal:F

    const/4 v0, 0x3

    .line 184
    invoke-static {p1, v4, v2, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 186
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xTotal:F

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mAngleBuffer:[[F

    iget v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mHistoryIndex:I

    aget-object v2, v0, v2

    aget v1, v2, v1

    add-float/2addr p1, v1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xTotal:F

    .line 187
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yTotal:F

    aget v2, v2, v3

    add-float/2addr v1, v2

    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yTotal:F

    .line 190
    array-length v2, v0

    int-to-float v2, v2

    div-float/2addr p1, v2

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xAverage:F

    .line 191
    array-length p1, v0

    int-to-float p1, p1

    div-float/2addr v1, p1

    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yAverage:F

    return-void
.end method

.method private resetDamper()V
    .locals 5

    const/4 v0, -0x1

    .line 196
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mHistoryIndex:I

    const/4 v0, 0x0

    .line 197
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xTotal:F

    .line 198
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yTotal:F

    .line 199
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xAverage:F

    .line 200
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yAverage:F

    .line 201
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mAngleBuffer:[[F

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    .line 202
    invoke-static {v4, v0}, Ljava/util/Arrays;->fill([FF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public disable()V
    .locals 1

    .line 78
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSensor:Landroid/hardware/Sensor;

    if-nez v0, :cond_0

    return-void

    .line 79
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 80
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mCorrectionListener:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->disable()V

    const/4 v0, 0x0

    .line 81
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    .line 82
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->resetDamper()V

    .line 83
    invoke-static {p0}, Lorg/lwjgl/glfw/CallbackBridge;->removeGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method public enable()V
    .locals 3

    .line 69
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSensor:Landroid/hardware/Sensor;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x2

    .line 70
    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mWarmup:I

    .line 71
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSensorManager:Landroid/hardware/SensorManager;

    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SAMPLE_RATE:I

    mul-int/lit16 v2, v2, 0x3e8

    invoke-virtual {v1, p0, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 72
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mCorrectionListener:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->enable()V

    .line 73
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mShouldHandleEvents:Z

    .line 74
    invoke-static {p0}, Lorg/lwjgl/glfw/CallbackBridge;->addGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onGrabState(Z)V
    .locals 1

    const/4 v0, 0x2

    .line 168
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mWarmup:I

    .line 169
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mShouldHandleEvents:Z

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 5

    .line 88
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mShouldHandleEvents:Z

    if-nez v0, :cond_0

    return-void

    .line 90
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mCurrentRotation:[F

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mPreviousRotation:[F

    const/16 v2, 0x10

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 91
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mCurrentRotation:[F

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v0, p1}, Landroid/hardware/SensorManager;->getRotationMatrixFromVector([F[F)V

    .line 94
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mWarmup:I

    const/4 v0, 0x1

    if-lez p1, :cond_1

    sub-int/2addr p1, v0

    .line 95
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mWarmup:I

    return-void

    .line 98
    :cond_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mAngleDifference:[F

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mCurrentRotation:[F

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mPreviousRotation:[F

    invoke-static {p1, v1, v2}, Landroid/hardware/SensorManager;->getAngleChange([F[F[F)V

    .line 99
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mAngleDifference:[F

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->damperValue([F)V

    .line 100
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xAverage:F

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float v1, v1, v2

    sget v4, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SENSITIVITY:F

    mul-float v1, v1, v4

    add-float/2addr p1, v1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    .line 101
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yAverage:F

    mul-float v1, v1, v2

    sget v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SENSITIVITY:F

    mul-float v1, v1, v2

    add-float/2addr p1, v1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    .line 104
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 105
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    add-float/2addr p1, v1

    const v1, 0x3fa66666    # 1.3f

    const/4 v2, 0x0

    cmpl-float p1, p1, v1

    if-lez p1, :cond_4

    .line 108
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    if-eqz v1, :cond_2

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    goto :goto_0

    :cond_2
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    :goto_0
    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    mul-float v1, v1, v3

    sub-float/2addr p1, v1

    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    .line 109
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    if-eqz v1, :cond_3

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    goto :goto_1

    :cond_3
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    :goto_1
    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    mul-float v1, v1, v3

    add-float/2addr p1, v1

    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    .line 110
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    .line 111
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    goto :goto_4

    .line 114
    :cond_4
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v1, 0x3f90a3d7    # 1.13f

    cmpl-float p1, p1, v1

    if-lez p1, :cond_6

    .line 115
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    iget-boolean v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    if-eqz v3, :cond_5

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    goto :goto_2

    :cond_5
    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    :goto_2
    iget v4, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    mul-float v3, v3, v4

    sub-float/2addr p1, v3

    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    .line 116
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    const/4 v3, 0x1

    .line 120
    :cond_6
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v1

    if-lez p1, :cond_8

    .line 121
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    if-eqz v1, :cond_7

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredX:F

    goto :goto_3

    :cond_7
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    :goto_3
    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    mul-float v1, v1, v3

    add-float/2addr p1, v1

    sput p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    .line 122
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mStoredY:F

    goto :goto_4

    :cond_8
    move v0, v3

    :goto_4
    if-eqz v0, :cond_9

    .line 128
    sget p1, Lorg/lwjgl/glfw/CallbackBridge;->mouseX:F

    sget v0, Lorg/lwjgl/glfw/CallbackBridge;->mouseY:F

    invoke-static {p1, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendCursorPos(FF)V

    :cond_9
    return-void
.end method

.method public updateOrientation()V
    .locals 6

    .line 134
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mWindowManager:Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    .line 135
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSurfaceRotation:I

    const/4 v1, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/high16 v3, -0x40800000    # -1.0f

    if-eqz v0, :cond_3

    const/4 v4, 0x0

    if-eq v0, v1, :cond_2

    const/4 v5, 0x2

    if-eq v0, v5, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 153
    :cond_0
    iput-boolean v4, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    .line 154
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    .line 155
    iput v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    goto :goto_0

    .line 148
    :cond_1
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    .line 149
    iput v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    .line 150
    iput v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    goto :goto_0

    .line 143
    :cond_2
    iput-boolean v4, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    .line 144
    iput v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    .line 145
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    goto :goto_0

    .line 138
    :cond_3
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->mSwapXY:Z

    .line 139
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    .line 140
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    .line 159
    :goto_0
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_X:Z

    if-eqz v0, :cond_4

    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    mul-float v0, v0, v3

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->xFactor:F

    .line 160
    :cond_4
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_Y:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    mul-float v0, v0, v3

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->yFactor:F

    :cond_5
    return-void
.end method
