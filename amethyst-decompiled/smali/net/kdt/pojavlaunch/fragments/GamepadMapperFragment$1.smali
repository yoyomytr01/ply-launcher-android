.class Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment$1;
.super Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;
.source "GamepadMapperFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->createGamepad(Landroid/view/View;Landroid/view/InputDevice;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;Landroid/view/View;Landroid/view/InputDevice;Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 78
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;

    invoke-direct {p0, p2, p3, p4, p5}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;-><init>(Landroid/view/View;Landroid/view/InputDevice;Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;Z)V

    return-void
.end method


# virtual methods
.method public handleGamepadInput(IF)V
    .locals 6

    const/16 v0, 0x6d

    if-ne p1, v0, :cond_1

    .line 82
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment$1;->this$0:Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;

    float-to-double v1, p2

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    cmpl-double v5, v1, v3

    if-lez v5, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;->access$000(Lnet/kdt/pojavlaunch/fragments/GamepadMapperFragment;Z)V

    .line 84
    :cond_1
    invoke-super {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/Gamepad;->handleGamepadInput(IF)V

    return-void
.end method
