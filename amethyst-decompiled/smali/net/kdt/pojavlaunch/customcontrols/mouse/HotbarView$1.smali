.class Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;
.super Ljava/lang/Object;
.source "HotbarView.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/GrabListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGrabState(Z)V
    .locals 1

    .line 33
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

    const/4 v0, -0x1

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->access$002(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;I)I

    .line 34
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->access$100(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    move-result-object p1

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->cancel()V

    return-void
.end method
