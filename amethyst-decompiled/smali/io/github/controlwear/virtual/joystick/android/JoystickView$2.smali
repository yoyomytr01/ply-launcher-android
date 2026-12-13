.class synthetic Lio/github/controlwear/virtual/joystick/android/JoystickView$2;
.super Ljava/lang/Object;
.source "JoystickView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/controlwear/virtual/joystick/android/JoystickView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$io$github$controlwear$virtual$joystick$android$JoystickView$AxisToCenter:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 583
    invoke-static {}, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->values()[Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$2;->$SwitchMap$io$github$controlwear$virtual$joystick$android$JoystickView$AxisToCenter:[I

    :try_start_0
    sget-object v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->BOTH:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    invoke-virtual {v1}, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$2;->$SwitchMap$io$github$controlwear$virtual$joystick$android$JoystickView$AxisToCenter:[I

    sget-object v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->X:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    invoke-virtual {v1}, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$2;->$SwitchMap$io$github$controlwear$virtual$joystick$android$JoystickView$AxisToCenter:[I

    sget-object v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->Y:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    invoke-virtual {v1}, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    return-void
.end method
