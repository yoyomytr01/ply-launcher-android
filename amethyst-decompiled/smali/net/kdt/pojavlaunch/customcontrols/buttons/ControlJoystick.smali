.class public Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;
.super Lio/github/controlwear/virtual/joystick/android/JoystickView;
.source "ControlJoystick.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;


# static fields
.field public static final DIRECTION_FORWARD_LOCK:I = 0x8


# instance fields
.field private mControlData:Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

.field private mCurrentDirectionInt:I

.field private final mDirectionBackward:[I

.field private final mDirectionForward:[I

.field private final mDirectionForwardLock:[I

.field private final mDirectionLeft:[I

.field private final mDirectionRight:[I

.field private mLastDirectionInt:I


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V
    .locals 1

    .line 41
    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/controlwear/virtual/joystick/android/JoystickView;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x155

    .line 32
    filled-new-array {v0}, [I

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionForwardLock:[I

    const/16 v0, 0x57

    .line 33
    filled-new-array {v0}, [I

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionForward:[I

    const/16 v0, 0x44

    .line 34
    filled-new-array {v0}, [I

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionRight:[I

    const/16 v0, 0x53

    .line 35
    filled-new-array {v0}, [I

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionBackward:[I

    const/16 v0, 0x41

    .line 36
    filled-new-array {v0}, [I

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionLeft:[I

    const/4 v0, -0x1

    .line 38
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mLastDirectionInt:I

    .line 39
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mCurrentDirectionInt:I

    .line 42
    invoke-direct {p0, p2, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->init(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)V

    return-void
.end method

.method static synthetic access$000(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)I
    .locals 0

    .line 29
    iget p0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mLastDirectionInt:I

    return p0
.end method

.method static synthetic access$002(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;I)I
    .locals 0

    .line 29
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mLastDirectionInt:I

    return p1
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)I
    .locals 0

    .line 29
    iget p0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mCurrentDirectionInt:I

    return p0
.end method

.method static synthetic access$102(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;I)I
    .locals 0

    .line 29
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mCurrentDirectionInt:I

    return p1
.end method

.method static synthetic access$200(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;II)I
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getDirectionInt(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;IZ)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendDirectionalKeycode(IZ)V

    return-void
.end method

.method static synthetic access$400(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)[I
    .locals 0

    .line 29
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionForwardLock:[I

    return-object p0
.end method

.method static synthetic access$500([IZ)V
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    return-void
.end method

.method private getDirectionInt(II)I
    .locals 2

    if-nez p2, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    int-to-double p1, p1

    const-wide v0, 0x4036800000000000L    # 22.5

    add-double/2addr p1, v0

    const-wide v0, 0x4046800000000000L    # 45.0

    div-double/2addr p1, v0

    const-wide/high16 v0, 0x4020000000000000L    # 8.0

    rem-double/2addr p1, v0

    double-to-int p1, p1

    return p1
.end method

.method private init(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)V
    .locals 0

    .line 52
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mControlData:Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    .line 53
    invoke-virtual {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p2

    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    const/16 p2, 0x23

    .line 54
    invoke-virtual {p0, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setDeadzone(I)V

    .line 55
    iget-boolean p1, p1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->absolute:Z

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setFixedCenter(Z)V

    const/4 p1, 0x1

    .line 56
    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setAutoReCenterButton(Z)V

    .line 58
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->injectBehaviors()V

    .line 60
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)V

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setOnMoveListener(Lio/github/controlwear/virtual/joystick/android/JoystickView$OnMoveListener;)V

    return-void
.end method

.method private sendDirectionalKeycode(IZ)V
    .locals 0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 164
    :pswitch_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionForwardLock:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    goto :goto_0

    .line 146
    :pswitch_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionRight:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    .line 147
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionBackward:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    goto :goto_0

    .line 150
    :pswitch_2
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionBackward:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    goto :goto_0

    .line 153
    :pswitch_3
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionBackward:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    .line 154
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionLeft:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    goto :goto_0

    .line 157
    :pswitch_4
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionLeft:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    goto :goto_0

    .line 160
    :pswitch_5
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionForward:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    .line 161
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionLeft:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    goto :goto_0

    .line 136
    :pswitch_6
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionForward:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    goto :goto_0

    .line 139
    :pswitch_7
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionForward:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    .line 140
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionRight:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    goto :goto_0

    .line 143
    :pswitch_8
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mDirectionRight:[I

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->sendInput([IZ)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static sendInput([IZ)V
    .locals 4

    .line 46
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p0, v1

    .line 47
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->getCurrentMods()I

    move-result v3

    invoke-static {v2, v3, p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(IIZ)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public synthetic applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$applySize(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z

    move-result p1

    return p1
.end method

.method public cloneButton()V
    .locals 2

    .line 108
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mControlData:Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    invoke-direct {v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V

    .line 109
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v1

    invoke-virtual {v1, v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->addJoystickButton(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V

    return-void
.end method

.method public synthetic computeCornerRadius(F)F
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$computeCornerRadius(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)F

    move-result p1

    return p1
.end method

.method public synthetic generateDynamicX(F)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$generateDynamicX(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic generateDynamicY(F)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$generateDynamicY(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public synthetic getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;
    .locals 1

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$getControlLayoutParent(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    return-object v0
.end method

.method public getControlView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;
    .locals 1

    .line 86
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mControlData:Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    return-object v0
.end method

.method public synthetic injectBehaviors()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectBehaviors(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic injectGrabListenerBehavior()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectGrabListenerBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic injectLayoutParamBehavior()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectLayoutParamBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic injectProperties()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public synthetic injectTouchEventBehavior()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$injectTouchEventBehavior(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method synthetic lambda$setProperties$0$net-kdt-pojavlaunch-customcontrols-buttons-ControlJoystick()V
    .locals 1

    .line 95
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mControlData:Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->forwardLock:Z

    if-eqz v0, :cond_0

    const/high16 v0, 0x42700000    # 60.0f

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    float-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setForwardLockDistance(I)V

    .line 96
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mControlData:Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    iget-boolean v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->absolute:Z

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setFixedCenter(Z)V

    return-void
.end method

.method public loadEditValues(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V
    .locals 1

    .line 125
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mControlData:Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;->loadJoystickValues(Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;)V

    return-void
.end method

.method public synthetic onGrabState(Z)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$onGrabState(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Z)V

    return-void
.end method

.method public synthetic onLongClick(Landroid/view/View;)Z
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$onLongClick(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Landroid/view/View;)Z

    move-result p1

    return p1
.end method

.method public synthetic preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;
    .locals 0

    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object p1

    return-object p1
.end method

.method public synthetic regenerateDynamicCoordinates()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$regenerateDynamicCoordinates(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method

.method public removeButton()V
    .locals 2

    .line 102
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getLayout()Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mJoystickDataList:Ljava/util/List;

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 103
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v0

    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public sendKeyPresses(Z)V
    .locals 0

    return-void
.end method

.method public setBackground()V
    .locals 3

    .line 115
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;

    move-result-object v1

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;->getLayoutScale()F

    move-result v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    mul-float v0, v0, v1

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->dpToPx(F)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setBorderWidth(I)V

    .line 116
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeColor:I

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setBorderColor(I)V

    .line 117
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v0

    iget v0, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->bgColor:I

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->setBackgroundColor(I)V

    return-void
.end method

.method public synthetic setDynamicX(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setDynamicX(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic setDynamicY(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setDynamicY(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    return-void
.end method

.method public setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V
    .locals 2

    .line 91
    move-object v0, p1

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->mControlData:Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    const/4 v1, 0x1

    .line 92
    iput-boolean v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->isHideable:Z

    .line 93
    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V

    .line 94
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;)V

    const-wide/16 v0, 0xa

    invoke-virtual {p0, p1, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlJoystick;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public synthetic setVisible(Z)V
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$setVisible(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;Z)V

    return-void
.end method

.method public synthetic snapAndAlign(FF)V
    .locals 0

    invoke-static {p0, p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$snapAndAlign(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;FF)V

    return-void
.end method

.method public synthetic updateProperties()V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface$-CC;->$default$updateProperties(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)V

    return-void
.end method
