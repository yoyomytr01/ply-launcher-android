.class public final synthetic Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture$$ExternalSyntheticLambda5;->f$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture$$ExternalSyntheticLambda5;->f$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;

    check-cast p1, Landroid/view/MotionEvent;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;->$r8$lambda$d-qivJ8A-IdKXioI5Eo0295CxYs(Lnet/kdt/pojavlaunch/customcontrols/mouse/AndroidPointerCapture;Landroid/view/MotionEvent;)V

    return-void
.end method
