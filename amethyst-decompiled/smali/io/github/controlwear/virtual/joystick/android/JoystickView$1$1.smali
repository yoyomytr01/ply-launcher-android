.class Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;
.super Ljava/lang/Object;
.source "JoystickView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->onViewAttachedToWindow(Landroid/view/View;)V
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

    .line 269
    iput-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 272
    iget-object v0, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    iget-object v0, v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-static {v0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->access$000(Lio/github/controlwear/virtual/joystick/android/JoystickView;)Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lio/github/controlwear/virtual/joystick/android/JoystickLockView;->setVisibility(I)V

    .line 273
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    iget-object v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    iget-object v1, v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-static {v1}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->access$100(Lio/github/controlwear/virtual/joystick/android/JoystickView;)I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    iget-object v2, v2, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-static {v2}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->access$100(Lio/github/controlwear/virtual/joystick/android/JoystickView;)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 274
    iget-object v1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    iget-object v1, v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-virtual {v1}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;->this$1:Lio/github/controlwear/virtual/joystick/android/JoystickView$1;

    iget-object v2, v2, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-static {v2}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->access$000(Lio/github/controlwear/virtual/joystick/android/JoystickView;)Lio/github/controlwear/virtual/joystick/android/JoystickLockView;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method
