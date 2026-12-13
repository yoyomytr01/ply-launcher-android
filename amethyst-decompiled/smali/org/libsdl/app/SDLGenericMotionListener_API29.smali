.class Lorg/libsdl/app/SDLGenericMotionListener_API29;
.super Lorg/libsdl/app/SDLGenericMotionListener_API26;
.source "SDLControllerManager.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 989
    invoke-direct {p0}, Lorg/libsdl/app/SDLGenericMotionListener_API26;-><init>()V

    return-void
.end method


# virtual methods
.method getPenDeviceType(Landroid/view/InputDevice;)I
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 997
    :cond_0
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/InputDevice;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x2

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    :goto_0
    return p1
.end method
