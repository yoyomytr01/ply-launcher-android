.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad$-CC;
.super Ljava/lang/Object;
.source "AbstractTouchpad.java"


# direct methods
.method public static $default$applyMotionVector(Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;[F)V
    .locals 2
    .param p0, "_this"    # Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;

    .line 0
    const/4 v0, 0x0

    .line 17
    aget v0, p1, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    invoke-interface {p0, v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AbstractTouchpad;->applyMotionVector(FF)V

    return-void
.end method
