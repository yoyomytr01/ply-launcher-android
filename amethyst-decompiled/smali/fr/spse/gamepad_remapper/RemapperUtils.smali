.class public Lfr/spse/gamepad_remapper/RemapperUtils;
.super Ljava/lang/Object;
.source "RemapperUtils.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buttonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;
    .locals 3

    .line 19
    sget v0, Lfr/spse/gamepad_remapper/R$string;->bind_process_waiting_button:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static buttonLabel(Landroid/content/res/Resources;II)Ljava/lang/String;
    .locals 2

    .line 23
    sget v0, Lfr/spse/gamepad_remapper/R$string;->bind_process_waiting_button:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 24
    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    .line 23
    invoke-virtual {p0, v0, p2}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static dist(FFFF)F
    .locals 0

    sub-float/2addr p2, p0

    sub-float/2addr p3, p1

    float-to-double p0, p2

    float-to-double p2, p3

    .line 15
    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static dpadLabel(Landroid/content/res/Resources;I)Ljava/lang/String;
    .locals 1

    .line 44
    sget v0, Lfr/spse/gamepad_remapper/R$string;->button_dpad:I

    invoke-static {p0, v0, p1}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static joystickButtonLabel(Landroid/content/res/Resources;I)Ljava/lang/String;
    .locals 3

    .line 37
    sget v0, Lfr/spse/gamepad_remapper/R$string;->bind_process_waiting_button:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 38
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p1, Lfr/spse/gamepad_remapper/R$string;->button_joystick:I

    .line 39
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 37
    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static joystickLabel(Landroid/content/res/Resources;II)Ljava/lang/String;
    .locals 3

    .line 30
    sget v0, Lfr/spse/gamepad_remapper/R$string;->bind_process_waiting_joystick:I

    .line 31
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 32
    invoke-virtual {p0, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 30
    invoke-virtual {p0, v0, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static shoulderLabel(Landroid/content/res/Resources;I)Ljava/lang/String;
    .locals 1

    .line 48
    sget v0, Lfr/spse/gamepad_remapper/R$string;->button_shoulder:I

    invoke-static {p0, v0, p1}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static triggerLabel(Landroid/content/res/Resources;I)Ljava/lang/String;
    .locals 1

    .line 52
    sget v0, Lfr/spse/gamepad_remapper/R$string;->button_trigger:I

    invoke-static {p0, v0, p1}, Lfr/spse/gamepad_remapper/RemapperUtils;->buttonLabel(Landroid/content/res/Resources;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
