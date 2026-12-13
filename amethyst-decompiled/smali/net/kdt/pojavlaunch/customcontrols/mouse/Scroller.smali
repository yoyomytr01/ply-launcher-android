.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;
.super Ljava/lang/Object;
.source "Scroller.java"


# instance fields
.field private mScrollOvershootH:F

.field private mScrollOvershootV:F

.field private final mScrollThreshold:F


# direct methods
.method public constructor <init>(F)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->mScrollThreshold:F

    return-void
.end method


# virtual methods
.method public performScroll(FF)V
    .locals 2

    .line 20
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->mScrollThreshold:F

    div-float/2addr p1, v0

    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->mScrollOvershootH:F

    add-float/2addr p1, v1

    div-float/2addr p2, v0

    .line 21
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->mScrollOvershootV:F

    add-float/2addr p2, v0

    float-to-int v0, p1

    float-to-int v1, p2

    if-nez v0, :cond_0

    if-eqz v1, :cond_1

    .line 23
    :cond_0
    invoke-static {p1, p2}, Lorg/lwjgl/glfw/CallbackBridge;->sendScroll(FF)V

    :cond_1
    int-to-float v0, v0

    sub-float/2addr p1, v0

    .line 24
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->mScrollOvershootH:F

    int-to-float p1, v1

    sub-float/2addr p2, p1

    .line 25
    iput p2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->mScrollOvershootV:F

    return-void
.end method

.method public performScroll([F)V
    .locals 2

    const/4 v0, 0x0

    .line 33
    aget v0, p1, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    invoke-virtual {p0, v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->performScroll(FF)V

    return-void
.end method

.method public resetScrollOvershoot()V
    .locals 1

    const/4 v0, 0x0

    .line 41
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->mScrollOvershootV:F

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Scroller;->mScrollOvershootH:F

    return-void
.end method
