.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    iput-boolean p2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad$$ExternalSyntheticLambda1;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;

    iget-boolean v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad$$ExternalSyntheticLambda1;->f$1:Z

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/Touchpad;->lambda$onGrabState$0$net-kdt-pojavlaunch-customcontrols-mouse-Touchpad(Z)V

    return-void
.end method
