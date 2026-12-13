.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
.super Ljava/lang/Object;
.source "GamepadMap.java"


# static fields
.field public static final MOUSE_LEFT:S = -0x3s

.field public static final MOUSE_MIDDLE:S = -0x4s

.field public static final MOUSE_RIGHT:S = -0x5s

.field public static final MOUSE_SCROLL_DOWN:S = -0x1s

.field public static final MOUSE_SCROLL_UP:S = -0x2s

.field public static final UNSPECIFIED:S = -0x6s


# instance fields
.field public BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public BUTTON_START:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

.field public DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

.field public DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

.field public DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

.field public DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public THUMBSTICK_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

.field public TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createAndInitializeButtons()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 2

    .line 60
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;-><init>()V

    .line 61
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 62
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 63
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 64
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 66
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_START:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 67
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 69
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 70
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 72
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 73
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 75
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 76
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 77
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 78
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 80
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 81
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 83
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 84
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 85
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 86
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    return-object v0
.end method

.method public static createEmptyMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 6

    .line 181
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->createAndInitializeButtons()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    .line 182
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->getButtons()[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget-object v4, v1, v3

    const/4 v5, 0x4

    .line 183
    new-array v5, v5, [S

    fill-array-data v5, :array_0

    iput-object v5, v4, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v0

    :array_0
    .array-data 2
        -0x6s
        -0x6s
        -0x6s
        -0x6s
    .end array-data
.end method

.method public static getDefaultGameMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 5

    .line 94
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->createEmptyMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    .line 96
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v2, 0x20

    const/4 v3, 0x0

    aput-short v2, v1, v3

    .line 97
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v2, 0x51

    aput-short v2, v1, v3

    .line 98
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v2, 0x45

    aput-short v2, v1, v3

    .line 99
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v2, 0x46

    aput-short v2, v1, v3

    .line 101
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    const/16 v2, 0x57

    aput-short v2, v1, v3

    .line 102
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    const/16 v2, 0x53

    aput-short v2, v1, v3

    .line 103
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    const/16 v2, 0x44

    aput-short v2, v1, v3

    .line 104
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    const/16 v2, 0x41

    aput-short v2, v1, v3

    .line 106
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v2, 0x154

    aput-short v2, v1, v3

    .line 107
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v4, 0x4f

    aput-short v4, v1, v3

    .line 108
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v4, 0x4b

    aput-short v4, v1, v3

    .line 109
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v4, 0x4a

    aput-short v4, v1, v3

    .line 111
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/4 v4, -0x2

    aput-short v4, v1, v3

    .line 112
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/4 v4, -0x1

    aput-short v4, v1, v3

    .line 114
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/4 v4, -0x5

    aput-short v4, v1, v3

    .line 115
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/4 v4, -0x3

    aput-short v4, v1, v3

    .line 117
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v4, 0x155

    aput-short v4, v1, v3

    .line 118
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    aput-short v2, v1, v3

    .line 119
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v2, 0x1

    iput-boolean v2, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->isToggleable:Z

    .line 121
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_START:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v2, 0x100

    aput-short v2, v1, v3

    .line 122
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v2, 0x102

    aput-short v2, v1, v3

    return-object v0
.end method

.method public static getDefaultMenuMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 9

    .line 131
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->createEmptyMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    .line 133
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/4 v2, -0x3

    const/4 v3, 0x0

    aput-short v2, v1, v3

    .line 134
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v2, 0x100

    aput-short v2, v1, v3

    .line 135
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/4 v4, -0x5

    aput-short v4, v1, v3

    .line 137
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v5, 0x154

    .line 138
    aput-short v5, v1, v3

    const/4 v5, 0x1

    .line 139
    aput-short v4, v1, v5

    .line 143
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    const/4 v4, 0x3

    const/4 v6, -0x2

    .line 144
    aput-short v6, v1, v4

    const/4 v7, 0x2

    aput-short v6, v1, v7

    aput-short v6, v1, v5

    aput-short v6, v1, v3

    .line 147
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;->keycodes:[S

    const/4 v8, -0x1

    .line 148
    aput-short v8, v1, v4

    aput-short v8, v1, v7

    aput-short v8, v1, v5

    aput-short v8, v1, v3

    .line 151
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v4, 0x4f

    aput-short v4, v1, v3

    .line 152
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v4, 0x4b

    aput-short v4, v1, v3

    .line 153
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    const/16 v4, 0x4a

    aput-short v4, v1, v3

    .line 155
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    aput-short v6, v1, v3

    .line 156
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    aput-short v8, v1, v3

    .line 158
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->keycodes:[S

    aput-short v2, v1, v3

    return-object v0
.end method

.method public static getSpecialKeycodeNames()[Ljava/lang/String;
    .locals 6

    .line 188
    const-string v4, "SCROLL_UP"

    const-string v5, "SCROLL_DOWN"

    const-string v0, "UNSPECIFIED"

    const-string v1, "MOUSE_RIGHT"

    const-string v2, "MOUSE_MIDDLE"

    const-string v3, "MOUSE_LEFT"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public getButtons()[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;
    .locals 3

    const/16 v0, 0x14

    .line 167
    new-array v0, v0, [Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    const/4 v1, 0x0

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/4 v1, 0x5

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_START:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    aput-object v2, v0, v1

    return-object v0
.end method

.method public resetPressedState()V
    .locals 1

    .line 35
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 36
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 37
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 38
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 40
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_START:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 41
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 43
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 44
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 46
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 47
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 49
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 50
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 52
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 53
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 54
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    .line 55
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;->resetButtonState()V

    return-void
.end method
