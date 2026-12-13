.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;
.super Ljava/lang/Object;
.source "TapDetector.java"


# static fields
.field public static final DETECTION_METHOD_BOTH:I = 0x3

.field public static final DETECTION_METHOD_DOWN:I = 0x1

.field public static final DETECTION_METHOD_UP:I = 0x2

.field private static final TAP_MAX_DELTA_MS:I = 0x12c

.field private static final TAP_MIN_DELTA_MS:I = -0x1

.field private static final TAP_SLOP_SQUARE_PX:I


# instance fields
.field private mCurrentTapNumber:I

.field private final mDetectionMethod:I

.field private mLastEventTime:J

.field private mLastX:F

.field private mLastY:F

.field private final mTapNumberToDetect:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const v0, 0x451c4000    # 2500.0f

    .line 25
    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    float-to-int v0, v0

    sput v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->TAP_SLOP_SQUARE_PX:I

    return-void
.end method

.method public constructor <init>(II)V
    .locals 2

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mCurrentTapNumber:I

    const-wide/16 v0, 0x0

    .line 32
    iput-wide v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastEventTime:J

    const v0, 0x461c3c00    # 9999.0f

    .line 33
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastX:F

    .line 34
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastY:F

    .line 41
    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mDetectionMethod:I

    .line 43
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->detectBothTouch()Z

    move-result p2

    if-eqz p2, :cond_0

    mul-int/lit8 p1, p1, 0x2

    :cond_0
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mTapNumberToDetect:I

    return-void
.end method

.method private detectBothTouch()Z
    .locals 2

    .line 127
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mDetectionMethod:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private detectDownTouch()Z
    .locals 2

    .line 119
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mDetectionMethod:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private detectUpTouch()Z
    .locals 2

    .line 123
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mDetectionMethod:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private resetTapDetectionState()V
    .locals 2

    const/4 v0, 0x0

    .line 112
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mCurrentTapNumber:I

    const-wide/16 v0, 0x0

    .line 113
    iput-wide v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastEventTime:J

    const v0, 0x461c3c00    # 9999.0f

    .line 114
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastX:F

    .line 115
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastY:F

    return-void
.end method


# virtual methods
.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 52
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    .line 56
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->detectDownTouch()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eqz v1, :cond_1

    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    .line 58
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    .line 60
    :goto_0
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->detectUpTouch()Z

    move-result v4

    const/4 v5, 0x6

    const/4 v6, 0x1

    if-eqz v4, :cond_3

    if-ne v0, v6, :cond_2

    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    if-ne v0, v5, :cond_3

    .line 62
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    :cond_3
    :goto_1
    if-ne v1, v3, :cond_4

    return v2

    .line 68
    :cond_4
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    .line 69
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    .line 70
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v7

    .line 73
    iget-wide v9, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastEventTime:J

    sub-long v9, v7, v9

    .line 74
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastX:F

    float-to-int p1, p1

    float-to-int v4, v3

    sub-int/2addr p1, v4

    .line 75
    iget v4, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastY:F

    float-to-int v4, v4

    float-to-int v11, v1

    sub-int/2addr v4, v11

    .line 78
    iput-wide v7, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastEventTime:J

    .line 79
    iput v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastX:F

    .line 80
    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mLastY:F

    .line 83
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mCurrentTapNumber:I

    if-lez v1, :cond_8

    const-wide/16 v7, -0x1

    cmp-long v1, v9, v7

    if-ltz v1, :cond_5

    const-wide/16 v7, 0x12c

    cmp-long v1, v9, v7

    if-gtz v1, :cond_5

    mul-int p1, p1, p1

    mul-int v4, v4, v4

    add-int/2addr p1, v4

    .line 84
    sget v1, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->TAP_SLOP_SQUARE_PX:I

    if-le p1, v1, :cond_8

    .line 86
    :cond_5
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mDetectionMethod:I

    const/4 v1, 0x3

    if-ne p1, v1, :cond_7

    if-eq v0, v6, :cond_6

    if-ne v0, v5, :cond_7

    .line 88
    :cond_6
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->resetTapDetectionState()V

    return v2

    .line 92
    :cond_7
    iput v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mCurrentTapNumber:I

    .line 98
    :cond_8
    iget p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mCurrentTapNumber:I

    add-int/2addr p1, v6

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mCurrentTapNumber:I

    .line 99
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->mTapNumberToDetect:I

    if-lt p1, v0, :cond_9

    .line 100
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->resetTapDetectionState()V

    return v6

    :cond_9
    return v2
.end method
