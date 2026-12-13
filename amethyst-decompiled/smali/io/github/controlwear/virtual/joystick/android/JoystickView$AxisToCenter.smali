.class public final enum Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;
.super Ljava/lang/Enum;
.source "JoystickView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/controlwear/virtual/joystick/android/JoystickView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "AxisToCenter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

.field public static final enum BOTH:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

.field public static final enum X:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

.field public static final enum Y:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 45
    new-instance v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    const-string v1, "BOTH"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->BOTH:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    new-instance v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    const-string v3, "X"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->X:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    new-instance v3, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    const-string v5, "Y"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->Y:Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    const/4 v5, 0x3

    .line 44
    new-array v5, v5, [Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->$VALUES:[Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;
    .locals 1

    .line 44
    const-class v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    return-object p0
.end method

.method public static values()[Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;
    .locals 1

    .line 44
    sget-object v0, Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->$VALUES:[Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    invoke-virtual {v0}, [Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lio/github/controlwear/virtual/joystick/android/JoystickView$AxisToCenter;

    return-object v0
.end method
