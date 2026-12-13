.class Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;
.super Ljava/lang/Object;
.source "ActionRow.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 36
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 2

    .line 39
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->access$000(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 44
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->access$100(Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;)V

    return v1

    .line 40
    :cond_1
    :goto_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow$1;->this$0:Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/ActionRow;->hide()V

    return v1
.end method
