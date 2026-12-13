.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "GamepadMapperAdapter.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;,
        Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;",
        ">;",
        "Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;"
    }
.end annotation


# static fields
.field private static final BUTTON_COUNT:I = 0x14


# instance fields
.field private mGamepadGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

.field private mGrabState:Z

.field private final mKeyAdapter:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mOldState:Z

.field private mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

.field private mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

.field private mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

.field private final mSpecialKeycodeCount:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 37
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGrabState:Z

    .line 35
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mOldState:Z

    .line 38
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->load()V

    .line 39
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x7f0d003b

    invoke-direct {v0, p1, v1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mKeyAdapter:Landroid/widget/ArrayAdapter;

    .line 40
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->getSpecialKeycodeNames()[Ljava/lang/String;

    move-result-object p1

    .line 41
    array-length v1, p1

    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSpecialKeycodeCount:I

    .line 42
    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 43
    invoke-static {}, Lnet/kdt/pojavlaunch/EfficientAndroidLWJGLKeycode;->generateKeyName()[Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ArrayAdapter;->addAll([Ljava/lang/Object;)V

    .line 44
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->createRebinderMap()V

    .line 45
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->updateRealButtons()V

    return-void
.end method

.method static synthetic access$300(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)Landroid/widget/ArrayAdapter;
    .locals 0

    .line 25
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mKeyAdapter:Landroid/widget/ArrayAdapter;

    return-object p0
.end method

.method static synthetic access$400(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;
    .locals 0

    .line 25
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    return-object p0
.end method

.method static synthetic access$500(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;
    .locals 0

    .line 25
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    return-object p0
.end method

.method static synthetic access$600(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;)I
    .locals 0

    .line 25
    iget p0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSpecialKeycodeCount:I

    return p0
.end method

.method private createRebinderMap()V
    .locals 5

    const/16 v0, 0x14

    .line 49
    new-array v1, v0, [Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    iput-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    .line 50
    new-array v0, v0, [Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 51
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    .line 53
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f080066

    const v4, 0x7f100050

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 54
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f080067

    const v4, 0x7f100051

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 55
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f08006a

    const v4, 0x7f100058

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 56
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f08006b

    const v4, 0x7f100059

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/4 v3, 0x3

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 57
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f080069

    const v4, 0x7f100055

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/4 v3, 0x4

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_START:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 58
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f080068

    const v4, 0x7f100052

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/4 v3, 0x5

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 59
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f0800ba

    const v4, 0x7f100057

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/4 v3, 0x6

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 60
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f0800b9

    const v4, 0x7f100056

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/4 v3, 0x7

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 61
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f0800af

    const v4, 0x7f100054

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0x8

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 62
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f0800ae

    const v4, 0x7f100053

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0x9

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 63
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f10005b

    const v4, 0x7f0800b4

    invoke-direct {v2, v4, v3}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0xa

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 64
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f10005d

    invoke-direct {v2, v4, v3}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0xb

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 65
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f10005c

    invoke-direct {v2, v4, v3}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0xc

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 66
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f10005a

    invoke-direct {v2, v4, v3}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0xd

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    .line 67
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f0800b5

    const v4, 0x7f100067

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0xe

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 68
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f0800b3

    const v4, 0x7f100066

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0xf

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 69
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f080071

    const v4, 0x7f100061

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0x10

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 70
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f08006e

    const v4, 0x7f10005e

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0x11

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 71
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f080070

    const v4, 0x7f100060

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0x12

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    .line 72
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    const v3, 0x7f08006f

    const v4, 0x7f10005f

    invoke-direct {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;-><init>(II)V

    const/16 v3, 0x13

    aput-object v2, v1, v3

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    return-void
.end method

.method private updateRealButtons()V
    .locals 4

    .line 76
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGrabState:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->getGameMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    goto :goto_0

    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->getMenuMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    .line 78
    :goto_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_A:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 79
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_B:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x1

    aput-object v2, v1, v3

    .line 80
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_X:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 81
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_Y:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x3

    aput-object v2, v1, v3

    .line 82
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_START:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x4

    aput-object v2, v1, v3

    .line 83
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->BUTTON_SELECT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x5

    aput-object v2, v1, v3

    .line 84
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x6

    aput-object v2, v1, v3

    .line 85
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->TRIGGER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/4 v3, 0x7

    aput-object v2, v1, v3

    .line 86
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/16 v3, 0x8

    aput-object v2, v1, v3

    .line 87
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->SHOULDER_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/16 v3, 0x9

    aput-object v2, v1, v3

    .line 88
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    const/16 v3, 0xa

    aput-object v2, v1, v3

    .line 89
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    const/16 v3, 0xb

    aput-object v2, v1, v3

    .line 90
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    const/16 v3, 0xc

    aput-object v2, v1, v3

    .line 91
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    const/16 v3, 0xd

    aput-object v2, v1, v3

    .line 92
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/16 v3, 0xe

    aput-object v2, v1, v3

    .line 93
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->THUMBSTICK_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/16 v3, 0xf

    aput-object v2, v1, v3

    .line 94
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_UP:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/16 v3, 0x10

    aput-object v2, v1, v3

    .line 95
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_DOWN:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/16 v3, 0x11

    aput-object v2, v1, v3

    .line 96
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/16 v3, 0x12

    aput-object v2, v1, v3

    .line 97
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRealButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DPAD_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadButton;

    const/16 v2, 0x13

    aput-object v0, v1, v2

    return-void
.end method

.method private updateStickIcons()V
    .locals 2

    .line 127
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGrabState:Z

    if-eqz v0, :cond_0

    const v0, 0x7f0800b2

    goto :goto_0

    :cond_0
    const v0, 0x7f0800b4

    .line 128
    :goto_0
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_FORWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    iput v0, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->iconResourceId:I

    .line 129
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_BACKWARD:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    iput v0, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->iconResourceId:I

    .line 130
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_RIGHT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    iput v0, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->iconResourceId:I

    .line 131
    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;->DIRECTION_LEFT:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadEmulatedButton;

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    iput v0, v1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;->iconResourceId:I

    return-void
.end method


# virtual methods
.method public attachGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V
    .locals 1

    .line 324
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGamepadGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    .line 325
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGrabState:Z

    invoke-interface {p1, v0}, Lnet/kdt/pojavlaunch/GrabListener;->onGrabState(Z)V

    return-void
.end method

.method public detachGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V
    .locals 0

    const/4 p1, 0x0

    .line 330
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGamepadGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    return-void
.end method

.method public getGameMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 1

    .line 314
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 121
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    array-length v0, v0

    return v0
.end method

.method public getMenuMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 1

    .line 309
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mSimulatedGamepadMap:Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    return-object v0
.end method

.method public isGrabbing()Z
    .locals 1

    .line 319
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGrabState:Z

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 25
    check-cast p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->onBindViewHolder(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;I)V
    .locals 0

    .line 110
    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->access$000(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;I)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 25
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;
    .locals 2

    .line 103
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0d003c

    const/4 v1, 0x0

    .line 104
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 105
    new-instance p2, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;-><init>(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public bridge synthetic onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 25
    check-cast p1, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->onViewRecycled(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;)V

    return-void
.end method

.method public onViewRecycled(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;)V
    .locals 0

    .line 115
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewRecycled(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 116
    invoke-static {p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;->access$100(Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$ViewHolder;)V

    return-void
.end method

.method public setGrabState(Z)V
    .locals 1

    .line 334
    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGrabState:Z

    .line 335
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGamepadGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    if-eqz v0, :cond_0

    invoke-interface {v0, p1}, Lnet/kdt/pojavlaunch/GrabListener;->onGrabState(Z)V

    .line 336
    :cond_0
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGrabState:Z

    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mOldState:Z

    if-ne p1, v0, :cond_1

    return-void

    .line 337
    :cond_1
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->updateRealButtons()V

    .line 338
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->updateStickIcons()V

    .line 339
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mRebinderButtons:[Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter$RebinderButton;

    array-length p1, p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->notifyItemRangeChanged(II)V

    .line 340
    iget-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mGrabState:Z

    iput-boolean p1, p0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapperAdapter;->mOldState:Z

    return-void
.end method
