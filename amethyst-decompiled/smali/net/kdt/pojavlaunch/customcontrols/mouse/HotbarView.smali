.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;
.super Landroid/view/View;
.source "HotbarView.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final HOTBAR_KEYS:[I


# instance fields
.field private final mDoubleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

.field private final mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

.field private final mGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

.field private mGuiScale:I

.field private mLastIndex:I

.field private mParentView:Landroid/view/View;

.field private mWidth:I


# direct methods
.method public static synthetic $r8$lambda$WG2syx6ag25oVgbTjpn33FV7Oxo(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)V
    .locals 0

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->repositionView()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x9

    .line 25
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->HOTBAR_KEYS:[I

    return-void

    :array_0
    .array-data 4
        0x31
        0x32
        0x33
        0x34
        0x35
        0x36
        0x37
        0x38
        0x39
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 43
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 23
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-direct {p1, v0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;-><init>(II)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDoubleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    .line 29
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    .line 30
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mLastIndex:I

    .line 44
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->initialize()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 48
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    const/4 p2, 0x2

    const/4 v0, 0x1

    invoke-direct {p1, p2, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;-><init>(II)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDoubleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    .line 29
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    .line 30
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mLastIndex:I

    .line 49
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->initialize()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 23
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    const/4 p2, 0x2

    const/4 p3, 0x1

    invoke-direct {p1, p2, p3}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;-><init>(II)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDoubleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    .line 29
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    .line 30
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mLastIndex:I

    .line 54
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->initialize()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 59
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 23
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    const/4 p2, 0x2

    const/4 p3, 0x1

    invoke-direct {p1, p2, p3}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;-><init>(II)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDoubleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    .line 29
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    new-instance p2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, p2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;-><init>(Landroid/os/Handler;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    .line 30
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$1;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mLastIndex:I

    .line 60
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->initialize()V

    return-void
.end method

.method static synthetic access$002(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;I)I
    .locals 0

    .line 22
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mLastIndex:I

    return p1
.end method

.method static synthetic access$100(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;
    .locals 0

    .line 22
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    return-object p0
.end method

.method private initialize()V
    .locals 0

    .line 64
    invoke-static {p0}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->addMCOptionListener(Lnet/kdt/pojavlaunch/utils/MCOptionUtils$MCOptionListener;)V

    return-void
.end method

.method private isLastEventInGesture(I)Z
    .locals 2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method private mcScale(I)I
    .locals 1

    .line 144
    iget v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGuiScale:I

    mul-int v0, v0, p1

    int-to-float p1, v0

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_SCALE_FACTOR:F

    div-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private repositionView()V
    .locals 4

    .line 88
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 89
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v1, :cond_0

    .line 91
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/16 v1, 0xb4

    .line 93
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mcScale(I)I

    move-result v1

    iput v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mWidth:I

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/16 v1, 0x14

    .line 94
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mcScale(I)I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    .line 95
    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    div-int/lit8 v2, v2, 0x2

    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mWidth:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 96
    sget v2, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    sub-int/2addr v2, v1

    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 97
    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 90
    :cond_0
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Incorrect LayoutParams type, expected ViewGroup.MarginLayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 2

    .line 69
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 70
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 72
    :cond_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 73
    check-cast v0, Landroid/view/View;

    iput-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mParentView:Landroid/view/View;

    .line 74
    invoke-virtual {v0, p0}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 76
    :cond_1
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->getMcScale()I

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGuiScale:I

    .line 77
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->repositionView()V

    .line 78
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    invoke-static {v0}, Lorg/lwjgl/glfw/CallbackBridge;->addGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 83
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 84
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGrabListener:Lnet/kdt/pojavlaunch/GrabListener;

    invoke-static {v0}, Lorg/lwjgl/glfw/CallbackBridge;->removeGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 1

    .line 172
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mParentView:Landroid/view/View;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-ne p2, p6, :cond_0

    if-ne p4, p8, :cond_0

    if-ne p3, p7, :cond_0

    if-eq p5, p9, :cond_1

    .line 175
    :cond_0
    new-instance p1, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)V

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    return-void
.end method

.method public onOptionChanged()V
    .locals 0

    .line 156
    invoke-virtual {p0, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onResolutionChanged()V
    .locals 1

    .line 149
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 150
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->getMcScale()I

    move-result v0

    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGuiScale:I

    .line 151
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;)V

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 107
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 108
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDoubleTapDetector:Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/TapDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 111
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    .line 112
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->isLastEventInGesture(I)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->cancel()V

    goto :goto_0

    .line 113
    :cond_1
    iget-object v2, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    invoke-virtual {v2}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->submit()V

    .line 115
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    cmpg-float v4, p1, v3

    if-ltz v4, :cond_6

    .line 117
    iget v4, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mWidth:I

    int-to-float v5, v4

    cmpl-float v5, p1, v5

    if-ltz v5, :cond_2

    goto :goto_1

    :cond_2
    int-to-float v4, v4

    .line 122
    sget-object v5, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->HOTBAR_KEYS:[I

    array-length v6, v5

    int-to-float v6, v6

    invoke-static {p1, v3, v4, v3, v6}, Lnet/kdt/pojavlaunch/utils/MathUtils;->map(FFFFF)F

    move-result p1

    float-to-int p1, p1

    .line 124
    iget v3, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mLastIndex:I

    if-ne p1, v3, :cond_4

    if-eqz v0, :cond_3

    .line 126
    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_DISABLE_SWAP_HAND:Z

    if-nez p1, :cond_3

    const/16 p1, 0x46

    invoke-static {p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(I)V

    :cond_3
    return v2

    .line 129
    :cond_4
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mLastIndex:I

    .line 130
    aget p1, v5, p1

    .line 131
    invoke-static {p1}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(I)V

    .line 133
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->cancel()V

    .line 135
    invoke-direct {p0, v1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->isLastEventInGesture(I)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->submit()V

    :cond_5
    return v2

    .line 119
    :cond_6
    :goto_1
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mDropGesture:Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;

    invoke-virtual {p1}, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->cancel()V

    return v2
.end method

.method public run()V
    .locals 2

    .line 161
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 162
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/utils/MCOptionUtils;->getMcScale()I

    move-result v0

    .line 163
    iget v1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGuiScale:I

    if-ne v0, v1, :cond_1

    return-void

    .line 164
    :cond_1
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mGuiScale:I

    .line 165
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->repositionView()V

    return-void
.end method

.method public setmLastIndex(I)V
    .locals 0

    .line 101
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->mLastIndex:I

    return-void
.end method
