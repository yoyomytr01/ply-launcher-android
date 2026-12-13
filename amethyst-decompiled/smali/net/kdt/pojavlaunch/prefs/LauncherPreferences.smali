.class public Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;
.super Ljava/lang/Object;
.source "LauncherPreferences.java"


# static fields
.field public static DEFAULT_PREF:Landroid/content/SharedPreferences; = null

.field public static PREF_ARC_CAPES:Z = false

.field public static PREF_BIG_CORE_AFFINITY:Z = false

.field public static PREF_BUTTONSIZE:F = 100.0f

.field public static PREF_BUTTON_ALL_CAPS:Z = false

.field public static PREF_CHECK_LIBRARY_SHA:Z = false

.field public static PREF_CUSTOM_JAVA_ARGS:Ljava/lang/String; = null

.field public static PREF_DEADZONE_SCALE:F = 0.0f

.field public static PREF_DEFAULTCTRL_PATH:Ljava/lang/String; = null

.field public static PREF_DEFAULT_RUNTIME:Ljava/lang/String; = null

.field public static PREF_DISABLE_GESTURES:Z = false

.field public static PREF_DISABLE_SWAP_HAND:Z = false

.field public static PREF_DOWNLOAD_SOURCE:Ljava/lang/String; = null

.field public static PREF_DUMP_SHADERS:Z = false

.field public static PREF_ENABLE_GYRO:Z = false

.field public static PREF_FORCE_ENABLE_TOUCHCONTROLLER:Z = false

.field public static PREF_FORCE_ENGLISH:Z = false

.field public static PREF_FORCE_VSYNC:Z = false

.field public static PREF_GYRO_INVERT_X:Z = false

.field public static PREF_GYRO_INVERT_Y:Z = false

.field public static PREF_GYRO_SAMPLE_RATE:I = 0x0

.field public static PREF_GYRO_SENSITIVITY:F = 0.0f

.field public static PREF_GYRO_SMOOTHING:Z = false

.field public static PREF_IGNORE_NOTCH:Z = false

.field public static PREF_KEYBOARD_PANNING:Z = false

.field public static final PREF_KEY_CURRENT_PROFILE:Ljava/lang/String; = "currentProfile"

.field public static final PREF_KEY_SKIP_NOTIFICATION_CHECK:Ljava/lang/String; = "skipNotificationPermissionCheck"

.field public static PREF_LONGPRESS_TRIGGER:I = 0x12c

.field public static PREF_MOUSESCALE:F = 1.0f

.field public static PREF_MOUSESPEED:F = 0.0f

.field public static PREF_MOUSE_GRAB_FORCE:Z = false

.field public static PREF_NOTCH_SIZE:I = 0x0

.field public static PREF_RAM_ALLOCATION:I = 0x0

.field public static PREF_SCALE_FACTOR:F = 0.0f

.field public static PREF_SKIP_NOTIFICATION_PERMISSION_CHECK:Z = false

.field public static PREF_SUSTAINED_PERFORMANCE:Z = false

.field public static PREF_TOUCHCONTROLLER_VIBRATE_LENGTH:I = 0x0

.field public static PREF_USE_ALTERNATE_SURFACE:Z = false

.field public static PREF_VERIFY_MANIFEST:Z = false

.field public static final PREF_VERSION_REPOS:Ljava/lang/String; = "https://piston-meta.mojang.com/mc/game/version_manifest_v2.json"

.field public static PREF_VIRTUAL_MOUSE_START:Z

.field public static PREF_VSYNC_IN_ZINK:Z

.field public static PREF_ZINK_PREFER_SYSTEM_DRIVER:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 36
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->CTRLDEF_FILE:Ljava/lang/String;

    sput-object v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULTCTRL_PATH:Ljava/lang/String;

    const/4 v0, 0x0

    .line 38
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_ENGLISH:Z

    const/4 v1, 0x1

    .line 40
    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CHECK_LIBRARY_SHA:Z

    .line 41
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    .line 42
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_SWAP_HAND:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 43
    sput v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESPEED:F

    .line 46
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SUSTAINED_PERFORMANCE:Z

    .line 47
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VIRTUAL_MOUSE_START:Z

    .line 48
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ARC_CAPES:Z

    .line 49
    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_USE_ALTERNATE_SURFACE:Z

    .line 50
    sput v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    .line 52
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    .line 53
    sput v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SENSITIVITY:F

    const/16 v3, 0x10

    .line 54
    sput v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SAMPLE_RATE:I

    .line 55
    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SMOOTHING:Z

    .line 56
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_X:Z

    .line 57
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_Y:Z

    .line 59
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_VSYNC:Z

    .line 61
    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTON_ALL_CAPS:Z

    .line 62
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DUMP_SHADERS:Z

    .line 63
    sput v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEADZONE_SCALE:F

    .line 64
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BIG_CORE_AFFINITY:Z

    .line 65
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ZINK_PREFER_SYSTEM_DRIVER:Z

    .line 67
    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VERIFY_MANIFEST:Z

    .line 68
    const-string v2, "default"

    sput-object v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DOWNLOAD_SOURCE:Ljava/lang/String;

    .line 69
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SKIP_NOTIFICATION_PERMISSION_CHECK:Z

    .line 70
    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VSYNC_IN_ZINK:Z

    .line 71
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_ENABLE_TOUCHCONTROLLER:Z

    const/16 v2, 0x64

    .line 72
    sput v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_TOUCHCONTROLLER_VIBRATE_LENGTH:I

    .line 74
    sput-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    .line 75
    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_KEYBOARD_PANNING:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static computeNotchSize(Landroid/app/Activity;)V
    .locals 3

    .line 209
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ge v0, v1, :cond_0

    return-void

    .line 212
    :cond_0
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    const/4 v2, 0x0

    if-lt v0, v1, :cond_1

    .line 213
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowMetrics;)Landroid/view/WindowInsets;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowInsets;)Landroid/view/DisplayCutout;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/DisplayCutout;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    goto :goto_0

    .line 215
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/View;)Landroid/view/WindowInsets;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/WindowInsets;)Landroid/view/DisplayCutout;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticApiModelOutline0;->m(Landroid/view/DisplayCutout;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    .line 219
    :goto_0
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 220
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sput v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_NOTCH_SIZE:I

    goto :goto_1

    :cond_2
    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    .line 221
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    sput v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_NOTCH_SIZE:I

    goto :goto_1

    .line 222
    :cond_3
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_NOTCH_SIZE:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 225
    :catch_0
    const-string v0, "NOTCH DETECTION"

    const-string v1, "No notch detected, or the device if in split screen mode"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, -0x1

    .line 226
    sput v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_NOTCH_SIZE:I

    .line 228
    :goto_1
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->updateWindowSize(Landroid/app/Activity;)V

    return-void
.end method

.method private static findBestRAMAllocation(Landroid/content/Context;)I
    .locals 3

    .line 154
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getTotalDeviceMemory(Landroid/content/Context;)I

    move-result p0

    const/16 v0, 0x400

    if-ge p0, v0, :cond_0

    const/16 p0, 0x128

    return p0

    :cond_0
    const/16 v0, 0x600

    if-ge p0, v0, :cond_1

    const/16 p0, 0x1c0

    return p0

    :cond_1
    const/16 v1, 0x800

    if-ge p0, v1, :cond_2

    const/16 p0, 0x290

    return p0

    .line 159
    :cond_2
    invoke-static {}, Lnet/kdt/pojavlaunch/Architecture;->is32BitsDevice()Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 p0, 0x2b8

    return p0

    :cond_3
    const/16 v2, 0xbf8

    if-ge p0, v2, :cond_4

    const/16 p0, 0x3a8

    return p0

    :cond_4
    const/16 v2, 0x1000

    if-ge p0, v2, :cond_5

    const/16 p0, 0x478

    return p0

    :cond_5
    const/16 v2, 0x1800

    if-ge p0, v2, :cond_6

    return v0

    :cond_6
    return v1
.end method

.method private static findBestResolution(Landroid/content/Context;Z)I
    .locals 2

    .line 172
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 173
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-eqz p1, :cond_0

    const/16 p1, 0x438

    goto :goto_0

    :cond_0
    const/16 p1, 0x2d0

    :goto_0
    if-gt v0, p1, :cond_1

    const/16 p0, 0x64

    return p0

    :cond_1
    const/high16 v1, 0x42c80000    # 100.0f

    int-to-float p1, p1

    mul-float p1, p1, v1

    int-to-float v0, v0

    div-float/2addr p1, v0

    .line 179
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x7f0b001c

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-float v0, p0

    div-float/2addr p1, v0

    float-to-double v0, p1

    .line 180
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    int-to-double p0, p0

    mul-double v0, v0, p0

    double-to-int p0, v0

    return p0
.end method

.method private static hasAllCoreSameFreq()Z
    .locals 4

    .line 196
    const-string v0, "/sys/devices/system/cpu/cpu"

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v1

    .line 198
    :try_start_0
    const-string v2, "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq"

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 199
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x1

    sub-int/2addr v1, v0

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/cpufreq/cpuinfo_max_freq"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 200
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_0

    return v0

    :catch_0
    move-exception v0

    .line 202
    const-string v1, "LauncherPreferences"

    const-string v2, "Failed to read CPU frequencies"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static isDevicePowerful(Landroid/content/Context;)Z
    .locals 3

    .line 186
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 187
    :cond_0
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->getTotalDeviceMemory(Landroid/content/Context;)I

    move-result v0

    const/16 v1, 0x1000

    if-gt v0, v1, :cond_1

    return v2

    .line 188
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 189
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x438

    if-ge p0, v0, :cond_2

    return v2

    .line 190
    :cond_2
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result p0

    const/4 v0, 0x4

    if-gt p0, v0, :cond_3

    return v2

    .line 191
    :cond_3
    invoke-static {}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->hasAllCoreSameFreq()Z

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    const/4 p0, 0x1

    return p0
.end method

.method public static loadPreferences(Landroid/content/Context;)V
    .locals 9

    .line 80
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->initStorageConstants(Landroid/content/Context;)V

    .line 81
    invoke-static {p0}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->isDevicePowerful(Landroid/content/Context;)Z

    move-result v0

    .line 83
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v2, "buttonscale"

    const/16 v3, 0x64

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    sput v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTONSIZE:F

    .line 84
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v2, "mousescale"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    sput v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESCALE:F

    .line 85
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "mousespeed"

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    sput v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSESPEED:F

    .line 86
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "ignoreNotch"

    const/4 v5, 0x0

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_IGNORE_NOTCH:Z

    .line 87
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string/jumbo v4, "timeLongPressTrigger"

    const/16 v6, 0x12c

    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_LONGPRESS_TRIGGER:I

    .line 88
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "force_english"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_ENGLISH:Z

    .line 89
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "checkLibraries"

    const/4 v6, 0x1

    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CHECK_LIBRARY_SHA:Z

    .line 90
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "disableGestures"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_GESTURES:Z

    .line 91
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "disableDoubleTap"

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_SWAP_HAND:Z

    .line 92
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "allocation"

    invoke-static {p0}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->findBestRAMAllocation(Landroid/content/Context;)I

    move-result v7

    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    sput v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_RAM_ALLOCATION:I

    .line 93
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "javaArgs"

    const-string v7, ""

    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CUSTOM_JAVA_ARGS:Ljava/lang/String;

    .line 94
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v8, "sustainedPerformance"

    invoke-interface {v1, v8, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SUSTAINED_PERFORMANCE:Z

    .line 95
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v8, "mouse_start"

    invoke-interface {v1, v8, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VIRTUAL_MOUSE_START:Z

    .line 96
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v8, "arc_capes"

    invoke-interface {v1, v8, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ARC_CAPES:Z

    .line 97
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v8, "alternate_surface"

    invoke-interface {v1, v8, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_USE_ALTERNATE_SURFACE:Z

    .line 98
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v8, "resolutionRatio"

    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->findBestResolution(Landroid/content/Context;Z)I

    move-result p0

    invoke-interface {v1, v8, p0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v2

    sput p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    .line 99
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "enableGyro"

    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    .line 100
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "gyroSensitivity"

    invoke-interface {p0, v1, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v2

    sput p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SENSITIVITY:F

    .line 101
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "gyroSampleRate"

    const/16 v8, 0x10

    invoke-interface {p0, v1, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SAMPLE_RATE:I

    .line 102
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "gyroSmoothing"

    invoke-interface {p0, v1, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_SMOOTHING:Z

    .line 103
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "gyroInvertX"

    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_X:Z

    .line 104
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "gyroInvertY"

    invoke-interface {p0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_Y:Z

    .line 105
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v1, "force_vsync"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_VSYNC:Z

    .line 106
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "buttonAllCaps"

    invoke-interface {p0, v0, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BUTTON_ALL_CAPS:Z

    .line 107
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "dump_shaders"

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DUMP_SHADERS:Z

    .line 108
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "gamepad_deadzone_scale"

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    int-to-float p0, p0

    div-float/2addr p0, v2

    sput p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEADZONE_SCALE:F

    .line 109
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "bigCoreAffinity"

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_BIG_CORE_AFFINITY:Z

    .line 110
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string/jumbo v0, "zinkPreferSystemDriver"

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ZINK_PREFER_SYSTEM_DRIVER:Z

    .line 111
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "downloadSource"

    const-string v1, "default"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DOWNLOAD_SOURCE:Ljava/lang/String;

    .line 112
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string/jumbo v0, "verifyManifest"

    invoke-interface {p0, v0, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VERIFY_MANIFEST:Z

    .line 113
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "skipNotificationPermissionCheck"

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SKIP_NOTIFICATION_PERMISSION_CHECK:Z

    .line 114
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string/jumbo v0, "vsync_in_zink"

    invoke-interface {p0, v0, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_VSYNC_IN_ZINK:Z

    .line 115
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "forceEnableTouchController"

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_FORCE_ENABLE_TOUCHCONTROLLER:Z

    .line 116
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string/jumbo v0, "touchControllerVibrateLength"

    invoke-interface {p0, v0, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    sput p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_TOUCHCONTROLLER_VIBRATE_LENGTH:I

    .line 117
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "always_grab_mouse"

    invoke-interface {p0, v0, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_MOUSE_GRAB_FORCE:Z

    .line 118
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "keyboardPanning"

    invoke-interface {p0, v0, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_KEYBOARD_PANNING:Z

    .line 121
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "defaultCtrl"

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->CTRLDEF_FILE:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 122
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->exists(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->CTRLDEF_FILE:Ljava/lang/String;

    :goto_0
    sput-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULTCTRL_PATH:Ljava/lang/String;

    .line 125
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CUSTOM_JAVA_ARGS:Ljava/lang/String;

    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/JREUtils;->parseJavaArguments(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 126
    const-string v1, "-Dorg.lwjgl.opengl.libname="

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 128
    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    sget-object v2, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_CUSTOM_JAVA_ARGS:Ljava/lang/String;

    .line 129
    invoke-virtual {v2, v0, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 128
    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 129
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 132
    :cond_2
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v0, "defaultRuntime"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 133
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p0, v0, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    goto :goto_2

    .line 135
    :cond_3
    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getInstalledRuntimes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_4

    .line 136
    sput-object v7, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    return-void

    .line 139
    :cond_4
    invoke-static {}, Lnet/kdt/pojavlaunch/multirt/MultiRTUtils;->getInstalledRuntimes()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/multirt/Runtime;

    iget-object p0, p0, Lnet/kdt/pojavlaunch/multirt/Runtime;->name:Ljava/lang/String;

    sput-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    .line 140
    sget-object p0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    sget-object v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DEFAULT_RUNTIME:Ljava/lang/String;

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :goto_2
    return-void
.end method

.method public static writeMGRendererSettings()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    const-string v0, "MG Config is "

    const-string v1, "Writing MG configs to "

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 236
    sget-object v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "mg_renderer_setting_angle"

    const-string v5, "0"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "enableANGLE"

    invoke-virtual {v2, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    sget-object v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "mg_renderer_setting_errorSetting"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "enableNoError"

    invoke-virtual {v2, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    sget-object v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "mg_renderer_setting_fsr"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "fsr1Setting"

    invoke-virtual {v2, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    sget-object v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "mg_renderer_computeShaderext"

    const/4 v6, 0x0

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    .line 242
    sget-object v4, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v7, "mg_renderer_setting_angleDepthClearFixMode"

    invoke-interface {v4, v7, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 243
    sget-object v7, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v8, "mg_renderer_setting_timerQueryExt"

    invoke-interface {v7, v8, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    .line 244
    sget-object v8, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v9, "mg_renderer_dsaExt"

    invoke-interface {v8, v9, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    .line 245
    const-string v9, "enableExtComputeShader"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v9, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    const-string v3, "angleDepthClearFixMode"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    const-string v3, "enableExtTimerQuery"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    const-string v3, "enableExtDirectStateAccess"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    sget-object v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "mg_renderer_multidrawCompute"

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "multidrawMode"

    if-eqz v3, :cond_0

    const/4 v3, 0x5

    .line 250
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 251
    :cond_0
    sget-object v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v6, "mg_renderer_setting_multidraw"

    invoke-interface {v3, v6, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    :goto_0
    sget-object v3, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->DEFAULT_PREF:Landroid/content/SharedPreferences;

    const-string v4, "mg_renderer_setting_glsl_cache_size"

    const-string v5, "128"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "maxGlslCacheSize"

    invoke-virtual {v2, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->DIR_DATA:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/MobileGlues"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "config.json"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    invoke-static {v3}, Lnet/kdt/pojavlaunch/utils/FileUtils;->ensureParentDirectory(Ljava/io/File;)V

    .line 256
    :try_start_0
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v5, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 257
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V

    .line 258
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v0, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Logger;->appendToLog(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 260
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method
