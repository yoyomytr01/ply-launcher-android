.class Lfr/spse/gamepad_remapper/RemapperView$4;
.super Ljava/lang/Object;
.source "RemapperView.java"

# interfaces
.implements Landroid/view/View$OnGenericMotionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lfr/spse/gamepad_remapper/RemapperView;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lfr/spse/gamepad_remapper/RemapperView;


# direct methods
.method constructor <init>(Lfr/spse/gamepad_remapper/RemapperView;)V
    .locals 0

    .line 226
    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$4;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 231
    iget-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$4;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {p1}, Lfr/spse/gamepad_remapper/RemapperView;->access$400(Lfr/spse/gamepad_remapper/RemapperView;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 232
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p1

    invoke-static {p1}, Lfr/spse/gamepad_remapper/RemapperView;->access$500(Landroid/view/InputDevice;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-static {p2}, Lfr/spse/gamepad_remapper/RemapperView;->isGamepadMotionEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 234
    :cond_1
    invoke-static {p2}, Lfr/spse/gamepad_remapper/RemapperView;->access$600(Landroid/view/MotionEvent;)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_2

    return v0

    .line 237
    :cond_2
    iget-object p2, p0, Lfr/spse/gamepad_remapper/RemapperView$4;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {p2}, Lfr/spse/gamepad_remapper/RemapperView;->access$700(Lfr/spse/gamepad_remapper/RemapperView;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperView$4;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    iget-object v1, v1, Lfr/spse/gamepad_remapper/RemapperView;->inputList:Ljava/util/List;

    iget-object v2, p0, Lfr/spse/gamepad_remapper/RemapperView$4;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {v2}, Lfr/spse/gamepad_remapper/RemapperView;->access$100(Lfr/spse/gamepad_remapper/RemapperView;)I

    move-result v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    iget-object p1, p0, Lfr/spse/gamepad_remapper/RemapperView$4;->this$0:Lfr/spse/gamepad_remapper/RemapperView;

    invoke-static {p1}, Lfr/spse/gamepad_remapper/RemapperView;->access$800(Lfr/spse/gamepad_remapper/RemapperView;)V

    :cond_3
    return v0
.end method
