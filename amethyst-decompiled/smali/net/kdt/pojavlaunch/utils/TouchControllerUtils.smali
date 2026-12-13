.class public Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;
.super Ljava/lang/Object;
.source "TouchControllerUtils.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/utils/TouchControllerUtils$VibrationHandler;
    }
.end annotation


# static fields
.field private static nextPointerId:I = 0x0

.field private static final pointerIdMap:Landroid/util/SparseIntArray;

.field public static proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient; = null

.field private static final socketName:Ljava/lang/String; = "Amethyst"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 47
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->pointerIdMap:Landroid/util/SparseIntArray;

    const/4 v0, 0x1

    .line 48
    sput v0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->nextPointerId:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initialize(Landroid/content/Context;Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;)V
    .locals 4

    .line 100
    const-string v0, "Amethyst"

    sget-object v1, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    if-eqz v1, :cond_0

    return-void

    .line 104
    :cond_0
    :try_start_0
    const-string v1, "TOUCH_CONTROLLER_PROXY_SOCKET"

    const/4 v2, 0x1

    invoke-static {v1, v0, v2}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 106
    const-string v2, "TouchController"

    const-string v3, "Failed to set TouchController environment variable"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    :goto_0
    invoke-static {v0}, Ltop/fifthlight/touchcontroller/proxy/client/android/transport/UnixSocketTransportKt;->UnixSocketTransport(Ljava/lang/String;)Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;

    move-result-object v0

    .line 109
    new-instance v1, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    sget-object v2, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;->TEXT_STATUS:Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;

    sget-object v3, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;->KEYBOARD_SHOW:Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;

    invoke-static {v2, v3}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticBackport6;->m(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;-><init>(Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;Ljava/util/Set;)V

    sput-object v1, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    .line 110
    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->run()V

    .line 111
    sget-object v0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    invoke-virtual {p1, v0}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->setClient(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;)V

    .line 112
    const-class p1, Landroid/os/Vibrator;

    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getSystemService(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Vibrator;

    if-eqz p0, :cond_1

    .line 114
    new-instance p1, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils$VibrationHandler;

    invoke-direct {p1, p0}, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils$VibrationHandler;-><init>(Landroid/os/Vibrator;)V

    .line 115
    sget-object p0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    invoke-virtual {p0, p1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->setVibrationHandler(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;)V

    :cond_1
    return-void
.end method

.method public static processTouchEvent(Landroid/view/MotionEvent;Landroid/view/View;)V
    .locals 7

    .line 51
    sget-object v0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    if-nez v0, :cond_0

    return-void

    .line 55
    :cond_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    const/4 v2, 0x1

    if-eq v0, v2, :cond_6

    const/4 v2, 0x2

    const-string v3, "TouchController"

    if-eq v0, v2, :cond_4

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3

    const/4 p1, 0x6

    if-eq v0, p1, :cond_1

    goto/16 :goto_2

    .line 85
    :cond_1
    sget-object p1, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    if-eqz p1, :cond_8

    .line 86
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result p1

    .line 87
    sget-object v0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->pointerIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    if-nez p0, :cond_2

    .line 89
    const-string p0, "Pointer up pointerId is 0"

    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2

    .line 92
    :cond_2
    invoke-virtual {v0, p0}, Landroid/util/SparseIntArray;->delete(I)V

    .line 93
    sget-object p1, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    invoke-virtual {p1, p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->removePointer(I)V

    goto/16 :goto_2

    .line 62
    :cond_3
    sget v0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->nextPointerId:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->nextPointerId:I

    .line 63
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 64
    sget-object v2, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->pointerIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    invoke-virtual {v2, v3, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 65
    sget-object v2, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    invoke-virtual {v2, v0, v3, p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->addPointer(IFF)V

    goto :goto_2

    .line 68
    :cond_4
    :goto_0
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-ge v1, v0, :cond_8

    .line 69
    sget-object v0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->pointerIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    if-nez v0, :cond_5

    .line 71
    const-string v0, "Move pointerId is 0"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    .line 74
    :cond_5
    sget-object v2, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v4, v5

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v5

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    invoke-virtual {v2, v0, v4, v5}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->addPointer(IFF)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 79
    :cond_6
    sget-object p0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    if-eqz p0, :cond_8

    .line 80
    invoke-virtual {p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->clearPointer()V

    .line 81
    sget-object p0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->pointerIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->clear()V

    goto :goto_2

    .line 57
    :cond_7
    sget v0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->nextPointerId:I

    add-int/lit8 v2, v0, 0x1

    sput v2, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->nextPointerId:I

    .line 58
    sget-object v2, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->pointerIdMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    invoke-virtual {v2, v3, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 59
    sget-object v2, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;->proxyClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v3

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-virtual {p0, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    invoke-virtual {v2, v0, v3, p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->addPointer(IFF)V

    :cond_8
    :goto_2
    return-void
.end method
