.class Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$1;
.super Ljava/lang/Object;
.source "ControlInterface.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->injectGrabListenerBehavior()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 314
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    .line 317
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-static {p1}, Lorg/lwjgl/glfw/CallbackBridge;->addGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    .line 322
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-interface {p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;->getControlView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 323
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;

    invoke-static {p1}, Lorg/lwjgl/glfw/CallbackBridge;->removeGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method
