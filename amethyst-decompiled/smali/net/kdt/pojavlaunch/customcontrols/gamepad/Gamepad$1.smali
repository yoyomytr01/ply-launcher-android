.class Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$1;
.super Ljava/lang/Object;
.source "Gamepad.java"

# interfaces
.implements Landroid/view/Choreographer$FrameCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;-><init>(Landroid/view/View;Landroid/view/InputDevice;Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 97
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doFrame(J)V
    .locals 1

    .line 100
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    invoke-static {v0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->access$000(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;J)V

    .line 101
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->access$100(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->access$200(Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;)Landroid/view/Choreographer;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/Choreographer;->postFrameCallback(Landroid/view/Choreographer$FrameCallback;)V

    :cond_0
    return-void
.end method
