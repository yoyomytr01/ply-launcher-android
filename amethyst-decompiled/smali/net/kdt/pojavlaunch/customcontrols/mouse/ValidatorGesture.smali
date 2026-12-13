.class public abstract Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;
.super Ljava/lang/Object;
.source "ValidatorGesture.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private mGestureActive:Z

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final cancel(Z)V
    .locals 1

    .line 41
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->mGestureActive:Z

    if-nez v0, :cond_0

    return-void

    .line 42
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 43
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->onGestureCancelled(Z)V

    const/4 p1, 0x0

    .line 44
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->mGestureActive:Z

    return-void
.end method

.method public abstract checkAndTrigger()Z
.end method

.method protected abstract getGestureDelay()I
.end method

.method public abstract onGestureCancelled(Z)V
.end method

.method public final run()V
    .locals 1

    .line 49
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->checkAndTrigger()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 50
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->mGestureActive:Z

    .line 51
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->onGestureCancelled(Z)V

    return-void
.end method

.method public final submit()Z
    .locals 3

    .line 27
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->mGestureActive:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 28
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->getGestureDelay()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/ValidatorGesture;->mGestureActive:Z

    return v0
.end method
