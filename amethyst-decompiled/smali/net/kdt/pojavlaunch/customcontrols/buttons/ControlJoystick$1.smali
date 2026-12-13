.class Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;
.super Ljava/lang/Object;
.source "ControlJoystick.java"

# interfaces
.implements Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->init(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onForwardLock(Z)V
    .locals 1

    .line 74
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$400(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)[I

    move-result-object v0

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$500([IZ)V

    return-void
.end method

.method public onMove(II)V
    .locals 2

    .line 63
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$100(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)I

    move-result v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$002(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;I)I

    .line 64
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-static {v0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$200(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;II)I

    move-result p1

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$102(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;I)I

    .line 66
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$000(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)I

    move-result p1

    iget-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-static {p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$100(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)I

    move-result p2

    if-eq p1, p2, :cond_0

    .line 67
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$000(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)I

    move-result p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$300(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;IZ)V

    .line 68
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$100(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)I

    move-result p2

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->access$300(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;IZ)V

    :cond_0
    return-void
.end method
