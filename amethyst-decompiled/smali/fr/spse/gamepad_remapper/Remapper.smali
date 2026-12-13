.class public Lfr/spse/gamepad_remapper/Remapper;
.super Ljava/lang/Object;
.source "Remapper.java"


# static fields
.field public static final AXIS_NONE:I = -0x1

.field private static final AXIS_TO_KEY_ACTIVATION_THRESHOLD:F = 0.6f

.field private static final AXIS_TO_KEY_RESET_THRESHOLD:F = 0.4f

.field public static final DPAD_CENTER:I = -0x9

.field private static final DPAD_DOWN:I = -0xc

.field private static final DPAD_LEFT:I = -0xd

.field private static final DPAD_RIGHT:I = -0xb

.field private static final DPAD_UP:I = -0xa

.field public static final SHARED_PREFERENCE_KEY:Ljava/lang/String; = "remapper_preference"


# instance fields
.field private final currentKeyValues:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final currentMotionValues:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final keyMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final motionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final reverseKeyMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final reverseMotionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 83
    const-string v0, "default_map"

    invoke-direct {p0, p1, v0}, Lfr/spse/gamepad_remapper/Remapper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseKeyMap:Ljava/util/Map;

    .line 59
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseMotionMap:Ljava/util/Map;

    .line 62
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->currentKeyValues:Landroid/util/SparseArray;

    .line 63
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->currentMotionValues:Landroid/util/SparseArray;

    .line 93
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->keyMap:Ljava/util/Map;

    .line 94
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->motionMap:Ljava/util/Map;

    .line 95
    const-string v0, "remapper_preference"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 97
    new-instance v0, Lorg/json/JSONObject;

    const-string v1, ""

    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 98
    const-string p1, "keyMap"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 99
    const-string p2, "motionMap"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 101
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v0

    .line 102
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 103
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 104
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 105
    iget-object v3, p0, Lfr/spse/gamepad_remapper/Remapper;->keyMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 108
    :cond_0
    invoke-virtual {p2}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p1

    .line 109
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 110
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 111
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 112
    iget-object v2, p0, Lfr/spse/gamepad_remapper/Remapper;->motionMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 115
    :cond_1
    iget-object p1, p0, Lfr/spse/gamepad_remapper/Remapper;->keyMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 116
    iget-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseKeyMap:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 118
    :cond_2
    iget-object p1, p0, Lfr/spse/gamepad_remapper/Remapper;->motionMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 119
    iget-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseMotionMap:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    :cond_3
    return-void
.end method

.method public constructor <init>(Ljava/util/Map;Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 65
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseKeyMap:Ljava/util/Map;

    .line 59
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseMotionMap:Ljava/util/Map;

    .line 62
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->currentKeyValues:Landroid/util/SparseArray;

    .line 63
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->currentMotionValues:Landroid/util/SparseArray;

    .line 66
    iput-object p1, p0, Lfr/spse/gamepad_remapper/Remapper;->keyMap:Ljava/util/Map;

    .line 67
    iput-object p2, p0, Lfr/spse/gamepad_remapper/Remapper;->motionMap:Ljava/util/Map;

    .line 69
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 70
    iget-object v1, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseKeyMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 72
    :cond_0
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    .line 73
    iget-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseMotionMap:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    return-void
.end method

.method private static getDeadzone(Landroid/view/MotionEvent;I)F
    .locals 1

    .line 152
    :try_start_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p0

    const v0, 0x1000010

    invoke-virtual {p0, p1, v0}, Landroid/view/InputDevice;->getMotionRange(II)Landroid/view/InputDevice$MotionRange;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 155
    invoke-virtual {p0}, Landroid/view/InputDevice$MotionRange;->getFlat()F

    move-result p0

    invoke-static {}, Lfr/spse/gamepad_remapper/Settings;->getDeadzoneScale()F

    move-result p1

    mul-float p0, p0, p1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 157
    :goto_0
    invoke-static {}, Lfr/spse/gamepad_remapper/Settings;->getDeadzoneScale()F

    move-result p1

    const v0, 0x3dcccccd    # 0.1f

    mul-float p1, p1, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 159
    :catch_0
    const-class p0, Lfr/spse/gamepad_remapper/Remapper;

    invoke-virtual {p0}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Dynamic Deadzone is not supported "

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const p0, 0x3e4ccccd    # 0.2f

    return p0
.end method

.method private static getMagnitude(FF)D
    .locals 1

    .line 165
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, v0, p0, p1}, Lfr/spse/gamepad_remapper/RemapperUtils;->dist(FFFF)F

    move-result p0

    float-to-double p0, p0

    return-wide p0
.end method

.method private getRemappedSource(Landroid/view/KeyEvent;)I
    .locals 2

    .line 292
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    invoke-static {p1}, Lfr/spse/gamepad_remapper/Remapper;->transformKeyEventInput(I)I

    move-result p1

    .line 293
    iget-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->keyMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    .line 294
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    return p1
.end method

.method private getRemappedSource(Landroid/view/MotionEvent;I)I
    .locals 1

    .line 301
    iget-object p1, p0, Lfr/spse/gamepad_remapper/Remapper;->reverseMotionMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-nez p1, :cond_0

    goto :goto_0

    .line 302
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p2

    :goto_0
    return p2
.end method

.method private static getRemappedValue(ILandroid/view/KeyEvent;)F
    .locals 2

    .line 309
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/16 v0, 0x10

    if-ne p0, v0, :cond_2

    .line 311
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/16 v1, 0x13

    if-eq v0, v1, :cond_3

    :cond_2
    const/16 v0, 0xf

    if-ne p0, v0, :cond_4

    .line 312
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p0

    const/16 p1, 0x15

    if-ne p0, p1, :cond_4

    :cond_3
    const/high16 p0, -0x40800000    # -1.0f

    return p0

    :cond_4
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method private getRemappedValue(ILandroid/view/MotionEvent;)F
    .locals 4

    .line 325
    invoke-direct {p0, p2, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedSource(Landroid/view/MotionEvent;I)I

    move-result v0

    .line 327
    invoke-direct {p0, v0}, Lfr/spse/gamepad_remapper/Remapper;->isAxis(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 328
    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p1

    return p1

    .line 334
    :cond_0
    iget-object v1, p0, Lfr/spse/gamepad_remapper/Remapper;->currentMotionValues:Landroid/util/SparseArray;

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v1, p1, v3}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 335
    :goto_0
    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getAxisValue(I)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    if-eqz p1, :cond_3

    const p1, 0x3ecccccd    # 0.4f

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_2

    const/high16 v2, 0x3f800000    # 1.0f

    :cond_2
    return v2

    :cond_3
    const p1, 0x3f19999a    # 0.6f

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_4

    const/high16 v2, 0x3f800000    # 1.0f

    :cond_4
    return v2
.end method

.method private handleJoystickInput(Landroid/view/MotionEvent;Lfr/spse/gamepad_remapper/GamepadHandler;II)V
    .locals 10

    .line 240
    invoke-direct {p0, p3, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedValue(ILandroid/view/MotionEvent;)F

    move-result v0

    .line 241
    invoke-direct {p0, p4, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedValue(ILandroid/view/MotionEvent;)F

    move-result v1

    .line 243
    invoke-static {v0, v1}, Lfr/spse/gamepad_remapper/Remapper;->getMagnitude(FF)D

    move-result-wide v2

    .line 244
    invoke-direct {p0, p1, p3}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedSource(Landroid/view/MotionEvent;I)I

    move-result v4

    invoke-static {p1, v4}, Lfr/spse/gamepad_remapper/Remapper;->getDeadzone(Landroid/view/MotionEvent;I)F

    move-result p1

    float-to-double v4, p1

    cmpg-double v6, v2, v4

    if-gez v6, :cond_0

    const/4 p1, 0x0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    float-to-double v6, v0

    div-double/2addr v6, v2

    sub-double v4, v2, v4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    float-to-double v8, v0

    div-double/2addr v4, v8

    mul-double v6, v6, v4

    double-to-float p1, v6

    float-to-double v0, v1

    div-double/2addr v0, v2

    mul-double v0, v0, v4

    double-to-float v0, v0

    .line 254
    :goto_0
    invoke-direct {p0, p3, p1, p2}, Lfr/spse/gamepad_remapper/Remapper;->handleMotionIfDifferent(IFLfr/spse/gamepad_remapper/GamepadHandler;)V

    .line 255
    invoke-direct {p0, p4, v0, p2}, Lfr/spse/gamepad_remapper/Remapper;->handleMotionIfDifferent(IFLfr/spse/gamepad_remapper/GamepadHandler;)V

    return-void
.end method

.method private handleMotionIfDifferent(IFLfr/spse/gamepad_remapper/GamepadHandler;)V
    .locals 1

    .line 259
    iget-object v0, p0, Lfr/spse/gamepad_remapper/Remapper;->currentMotionValues:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    if-eqz v0, :cond_0

    .line 260
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_1

    .line 261
    :cond_0
    invoke-interface {p3, p1, p2}, Lfr/spse/gamepad_remapper/GamepadHandler;->handleGamepadInput(IF)V

    .line 262
    iget-object p3, p0, Lfr/spse/gamepad_remapper/Remapper;->currentMotionValues:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p3, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_1
    return-void
.end method

.method private isAxis(I)Z
    .locals 5

    .line 347
    sget-object v0, Lfr/spse/gamepad_remapper/Settings;->SUPPORTED_AXIS:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static transformKeyEventInput(I)I
    .locals 1

    const/16 v0, 0x13

    if-eq p0, v0, :cond_3

    const/16 v0, 0x14

    if-ne p0, v0, :cond_0

    goto :goto_1

    :cond_0
    const/16 v0, 0x16

    if-eq p0, v0, :cond_2

    const/16 v0, 0x15

    if-ne p0, v0, :cond_1

    goto :goto_0

    :cond_1
    return p0

    :cond_2
    :goto_0
    const/16 p0, 0xf

    return p0

    :cond_3
    :goto_1
    const/16 p0, 0x10

    return p0
.end method

.method public static wipePreferences(Landroid/content/Context;)V
    .locals 3

    .line 140
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const-string v2, "remapper_preference"

    if-lt v0, v1, :cond_0

    .line 141
    invoke-static {p0, v2}, Lkotlin/io/path/PathTreeWalk$$ExternalSyntheticApiModelOutline0;->m(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 143
    invoke-virtual {p0, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 144
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 145
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method


# virtual methods
.method public handleKeyEventInput(Landroid/view/KeyEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z
    .locals 2

    .line 274
    invoke-static {p1}, Lfr/spse/gamepad_remapper/RemapperView;->isGamepadKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 275
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 276
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-lez v0, :cond_2

    return v1

    .line 278
    :cond_2
    invoke-direct {p0, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedSource(Landroid/view/KeyEvent;)I

    move-result v0

    .line 279
    invoke-static {v0, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedValue(ILandroid/view/KeyEvent;)F

    move-result p1

    .line 280
    iget-object v1, p0, Lfr/spse/gamepad_remapper/Remapper;->currentKeyValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    if-eqz v1, :cond_3

    .line 281
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    cmpl-float v1, p1, v1

    if-eqz v1, :cond_4

    .line 282
    :cond_3
    invoke-interface {p2, v0, p1}, Lfr/spse/gamepad_remapper/GamepadHandler;->handleGamepadInput(IF)V

    .line 283
    iget-object p2, p0, Lfr/spse/gamepad_remapper/Remapper;->currentKeyValues:Landroid/util/SparseArray;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_4
    const/4 p1, 0x1

    return p1
.end method

.method public handleMotionEventInput(Landroid/view/MotionEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z
    .locals 3

    .line 224
    invoke-static {p1}, Lfr/spse/gamepad_remapper/RemapperView;->isGamepadMotionEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0xf

    .line 226
    invoke-direct {p0, v0, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedValue(ILandroid/view/MotionEvent;)F

    move-result v2

    invoke-direct {p0, v0, v2, p2}, Lfr/spse/gamepad_remapper/Remapper;->handleMotionIfDifferent(IFLfr/spse/gamepad_remapper/GamepadHandler;)V

    const/16 v0, 0x10

    .line 227
    invoke-direct {p0, v0, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedValue(ILandroid/view/MotionEvent;)F

    move-result v2

    invoke-direct {p0, v0, v2, p2}, Lfr/spse/gamepad_remapper/Remapper;->handleMotionIfDifferent(IFLfr/spse/gamepad_remapper/GamepadHandler;)V

    const/16 v0, 0x12

    .line 228
    invoke-direct {p0, v0, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedValue(ILandroid/view/MotionEvent;)F

    move-result v2

    invoke-direct {p0, v0, v2, p2}, Lfr/spse/gamepad_remapper/Remapper;->handleMotionIfDifferent(IFLfr/spse/gamepad_remapper/GamepadHandler;)V

    const/16 v0, 0x11

    .line 229
    invoke-direct {p0, v0, p1}, Lfr/spse/gamepad_remapper/Remapper;->getRemappedValue(ILandroid/view/MotionEvent;)F

    move-result v2

    invoke-direct {p0, v0, v2, p2}, Lfr/spse/gamepad_remapper/Remapper;->handleMotionIfDifferent(IFLfr/spse/gamepad_remapper/GamepadHandler;)V

    const/4 v0, 0x1

    .line 231
    invoke-direct {p0, p1, p2, v1, v0}, Lfr/spse/gamepad_remapper/Remapper;->handleJoystickInput(Landroid/view/MotionEvent;Lfr/spse/gamepad_remapper/GamepadHandler;II)V

    const/16 v1, 0xb

    const/16 v2, 0xe

    .line 232
    invoke-direct {p0, p1, p2, v1, v2}, Lfr/spse/gamepad_remapper/Remapper;->handleJoystickInput(Landroid/view/MotionEvent;Lfr/spse/gamepad_remapper/GamepadHandler;II)V

    return v0
.end method

.method public save(Landroid/content/Context;)V
    .locals 1

    .line 174
    const-string v0, "default_map"

    invoke-virtual {p0, p1, v0}, Lfr/spse/gamepad_remapper/Remapper;->save(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public save(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7

    .line 185
    const-string v0, "remapper_preference"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 186
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 187
    iget-object v1, p0, Lfr/spse/gamepad_remapper/Remapper;->keyMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "Failed to save to shared preferences"

    const-class v4, Lfr/spse/gamepad_remapper/Remapper;

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 189
    :try_start_0
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v5, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 191
    :catch_0
    invoke-virtual {v4}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 195
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 196
    iget-object v2, p0, Lfr/spse/gamepad_remapper/Remapper;->motionMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 198
    :try_start_1
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    .line 200
    :catch_1
    invoke-virtual {v4}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 204
    :cond_1
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 206
    :try_start_2
    const-string v3, "keyMap"

    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 207
    const-string v0, "motionMap"

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_2

    :catch_2
    move-exception v0

    .line 209
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 212
    :goto_2
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
