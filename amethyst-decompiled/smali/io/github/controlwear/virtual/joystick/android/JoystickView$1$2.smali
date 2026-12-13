.class Lio/github/controlwear/virtual/joystick/android/JoystickView$1$2;
.super Ljava/lang/Object;
.source "JoystickView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->onViewDetachedFromWindow(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;


# direct methods
.method constructor <init>(Lio/github/controlwear/virtual/joystick/android/JoystickView$1;)V
    .locals 0

    .line 283
    iput-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$2;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 287
    :try_start_0
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$2;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    iget-object v0, v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-static {v0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->access$000(Lio/github/controlwear/virtual/joystick/android/JoystickView;)Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 288
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$2;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    iget-object v0, v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-virtual {v0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$2;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    iget-object v1, v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-static {v1}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->access$000(Lio/github/controlwear/virtual/joystick/android/JoystickView;)Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 290
    :catch_0
    const-class v0, Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-virtual {v0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "View already removed !"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void
.end method
