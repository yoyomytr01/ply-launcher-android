.class Lorg/libsdl/app/SDLHapticHandler_API31;
.super Lorg/libsdl/app/SDLHapticHandler;
.source "SDLControllerManager.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 577
    invoke-direct {p0}, Lorg/libsdl/app/SDLHapticHandler;-><init>()V

    return-void
.end method

.method private vibrate(Landroid/os/Vibrator;FI)V
    .locals 2

    .line 611
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-nez v0, :cond_1

    .line 617
    invoke-virtual {p1}, Landroid/os/Vibrator;->cancel()V

    return-void

    :cond_1
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p2, p2, v0

    .line 621
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/16 v0, 0xff

    if-le p2, v0, :cond_2

    const/16 p2, 0xff

    :cond_2
    const/4 v0, 0x1

    if-ge p2, v0, :cond_3

    .line 626
    invoke-virtual {p1}, Landroid/os/Vibrator;->cancel()V

    return-void

    :cond_3
    int-to-long v0, p3

    .line 630
    :try_start_0
    invoke-static {v0, v1, p2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(JI)Landroid/os/VibrationEffect;

    move-result-object p2

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/Vibrator;Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 635
    :catch_0
    invoke-virtual {p1, v0, v1}, Landroid/os/Vibrator;->vibrate(J)V

    :goto_0
    return-void
.end method


# virtual methods
.method rumble(IFFI)V
    .locals 5

    .line 588
    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 593
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-ge v0, v1, :cond_1

    return-void

    .line 598
    :cond_1
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/InputDevice;)Landroid/os/VibratorManager;

    move-result-object p1

    .line 599
    invoke-static {p1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/VibratorManager;)[I

    move-result-object v0

    .line 600
    array-length v1, v0

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-lt v1, v2, :cond_2

    .line 601
    aget v1, v0, v3

    invoke-static {p1, v1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/VibratorManager;I)Landroid/os/Vibrator;

    move-result-object v1

    invoke-direct {p0, v1, p2, p4}, Lorg/libsdl/app/SDLHapticHandler_API31;->vibrate(Landroid/os/Vibrator;FI)V

    .line 602
    aget p2, v0, v4

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/VibratorManager;I)Landroid/os/Vibrator;

    move-result-object p1

    invoke-direct {p0, p1, p3, p4}, Lorg/libsdl/app/SDLHapticHandler_API31;->vibrate(Landroid/os/Vibrator;FI)V

    goto :goto_0

    .line 603
    :cond_2
    array-length v1, v0

    if-ne v1, v4, :cond_3

    const v1, 0x3f19999a    # 0.6f

    mul-float p2, p2, v1

    const v1, 0x3ecccccd    # 0.4f

    mul-float p3, p3, v1

    add-float/2addr p2, p3

    .line 605
    aget p3, v0, v3

    invoke-static {p1, p3}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/os/VibratorManager;I)Landroid/os/Vibrator;

    move-result-object p1

    invoke-direct {p0, p1, p2, p4}, Lorg/libsdl/app/SDLHapticHandler_API31;->vibrate(Landroid/os/Vibrator;FI)V

    :cond_3
    :goto_0
    return-void
.end method

.method run(IFI)V
    .locals 0

    .line 580
    invoke-virtual {p0, p1}, Lorg/libsdl/app/SDLHapticHandler_API31;->getHaptic(I)Lorg/libsdl/app/SDLHapticHandler$SDLHaptic;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 582
    iget-object p1, p1, Lorg/libsdl/app/SDLHapticHandler$SDLHaptic;->vib:Landroid/os/Vibrator;

    invoke-direct {p0, p1, p2, p3}, Lorg/libsdl/app/SDLHapticHandler_API31;->vibrate(Landroid/os/Vibrator;FI)V

    :cond_0
    return-void
.end method
