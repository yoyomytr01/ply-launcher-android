.class public Lfr/spse/gamepad_remapper/Settings;
.super Ljava/lang/Object;
.source "Settings.java"


# static fields
.field public static final DEADZONE_MIN:F = 0.1f

.field private static DEADZONE_SCALE:F

.field public static final SUPPORTED_AXIS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xd

    .line 19
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lfr/spse/gamepad_remapper/Settings;->SUPPORTED_AXIS:[I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 25
    sput v0, Lfr/spse/gamepad_remapper/Settings;->DEADZONE_SCALE:F

    return-void

    :array_0
    .array-data 4
        0xf
        0x10
        0xc
        0xd
        0x0
        0x1
        0xb
        0xe
        0x16
        0x17
        0x13
        0x12
        0x11
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDeadzoneScale()F
    .locals 1

    .line 31
    sget v0, Lfr/spse/gamepad_remapper/Settings;->DEADZONE_SCALE:F

    return v0
.end method

.method public static setDeadzoneScale(F)V
    .locals 0

    .line 40
    sput p0, Lfr/spse/gamepad_remapper/Settings;->DEADZONE_SCALE:F

    return-void
.end method
