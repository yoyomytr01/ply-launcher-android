.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda2;->f$1:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout$$ExternalSyntheticLambda2;->f$1:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->lambda$editControlButton$0$net-kdt-pojavlaunch-customcontrols-ControlLayout(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method
