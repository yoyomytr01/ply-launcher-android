.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;
.super Ljava/lang/Object;
.source "PointerTracker.java"


# instance fields
.field private mColdStart:Z

.field private mLastX:F

.field private mLastY:F

.field private final mMotionVector:[F

.field private mPointerCount:I

.field private mTrackedPointerId:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 6
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mColdStart:Z

    const/4 v0, 0x2

    .line 10
    new-array v0, v0, [F

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mMotionVector:[F

    return-void
.end method


# virtual methods
.method public cancelTracking()V
    .locals 1

    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mColdStart:Z

    return-void
.end method

.method public getMotionVector()[F
    .locals 1

    .line 41
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mMotionVector:[F

    return-object v0
.end method

.method public startTracking(Landroid/view/MotionEvent;)V
    .locals 1

    const/4 v0, 0x0

    .line 13
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mColdStart:Z

    .line 14
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mTrackedPointerId:I

    .line 15
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mPointerCount:I

    .line 16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mLastX:F

    .line 17
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mLastY:F

    return-void
.end method

.method public trackEvent(Landroid/view/MotionEvent;)I
    .locals 5

    .line 25
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mTrackedPointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    .line 26
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_0

    .line 27
    iget v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mPointerCount:I

    if-ne v2, v1, :cond_0

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mColdStart:Z

    if-eqz v1, :cond_1

    .line 28
    :cond_0
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->startTracking(Landroid/view/MotionEvent;)V

    const/4 v0, 0x0

    .line 31
    :cond_1
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    .line 32
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    .line 33
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mMotionVector:[F

    iget v4, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mLastX:F

    sub-float v4, v1, v4

    aput v4, v2, v3

    .line 34
    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mLastY:F

    sub-float v3, p1, v3

    const/4 v4, 0x1

    aput v3, v2, v4

    .line 35
    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mLastX:F

    .line 36
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/PointerTracker;->mLastY:F

    return v0
.end method
