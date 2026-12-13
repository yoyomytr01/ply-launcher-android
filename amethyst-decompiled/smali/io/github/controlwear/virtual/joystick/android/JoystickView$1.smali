.class Lio/github/controlwear/virtual/joystick/android/JoystickView$1;
.super Ljava/lang/Object;
.source "JoystickView.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/github/controlwear/virtual/joystick/android/JoystickView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;


# direct methods
.method constructor <init>(Lio/github/controlwear/virtual/joystick/android/JoystickView;)V
    .locals 0

    .line 266
    iput-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 3

    .line 269
    iget-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    new-instance v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;

    invoke-direct {v0, p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$1;-><init>(Lio/github/controlwear/virtual/joystick/android/JoystickView$1;)V

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 3

    .line 282
    iget-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    invoke-virtual {p1, p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 283
    iget-object p1, p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1;->this$0:Lio/github/controlwear/virtual/joystick/android/JoystickView;

    new-instance v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$2;

    invoke-direct {v0, p0}, Lio/github/controlwear/virtual/joystick/android/JoystickView$1$2;-><init>(Lio/github/controlwear/virtual/joystick/android/JoystickView$1;)V

    const-wide/16 v1, 0x3e8

    invoke-virtual {p1, v0, v1, v2}, Lio/github/controlwear/virtual/joystick/android/JoystickView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
