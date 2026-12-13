.class public final Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;
.super Ljava/lang/Object;
.source "LauncherProxyClient.kt"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;,
        Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;,
        Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000h\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\"\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u00002\u00020\u0001:\u0003345B!\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000e\u0008\u0002\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0006\u0010\"\u001a\u00020#J\u001e\u0010$\u001a\u00020#2\u0006\u0010%\u001a\u00020&2\u0006\u0010\'\u001a\u00020(2\u0006\u0010)\u001a\u00020(J\u000e\u0010*\u001a\u00020#2\u0006\u0010%\u001a\u00020&J\u0006\u0010+\u001a\u00020#J\u0008\u0010,\u001a\u00020#H\u0002J\u0016\u0010-\u001a\u00020#2\u000c\u0010.\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005H\u0002J\u000e\u0010/\u001a\u00020#2\u0006\u00100\u001a\u000201J\u0008\u00102\u001a\u00020#H\u0016R\u000e\u0010\t\u001a\u00020\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u0004\u00a2\u0006\u0002\n\u0000R \u0010\u0004\u001a\u0014\u0012\u000c\u0012\n \u000e*\u0004\u0018\u00010\u00060\u00060\rj\u0002`\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0010\u001a\u0004\u0018\u00010\u0011X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013\"\u0004\u0008\u0014\u0010\u0015R\u001c\u0010\u0016\u001a\u0004\u0018\u00010\u0017X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\"\u0004\u0008\u001a\u0010\u001bR\u001c\u0010\u001c\u001a\u0004\u0018\u00010\u001dX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u001f\"\u0004\u0008 \u0010!\u00a8\u00066"
    }
    d2 = {
        "Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;",
        "Ljava/lang/AutoCloseable;",
        "transport",
        "Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;",
        "capabilities",
        "",
        "Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;",
        "<init>",
        "(Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;Ljava/util/Set;)V",
        "running",
        "Ljava/util/concurrent/atomic/AtomicBoolean;",
        "messageClient",
        "Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;",
        "Ljava/util/HashSet;",
        "kotlin.jvm.PlatformType",
        "Lkotlin/collections/HashSet;",
        "vibrationHandler",
        "Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;",
        "getVibrationHandler",
        "()Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;",
        "setVibrationHandler",
        "(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;)V",
        "inputHandler",
        "Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;",
        "getInputHandler",
        "()Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;",
        "setInputHandler",
        "(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;)V",
        "keyboardShowHandler",
        "Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;",
        "getKeyboardShowHandler",
        "()Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;",
        "setKeyboardShowHandler",
        "(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;)V",
        "run",
        "",
        "addPointer",
        "index",
        "",
        "x",
        "",
        "y",
        "removePointer",
        "clearPointer",
        "sendCapabilities",
        "updateCapabilities",
        "newCapabilities",
        "updateTextInputState",
        "newState",
        "Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;",
        "close",
        "VibrationHandler",
        "InputHandler",
        "KeyboardShowHandler",
        "TouchController-Proxy-Client"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private capabilities:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;",
            ">;"
        }
    .end annotation
.end field

.field private inputHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;

.field private keyboardShowHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;

.field private final messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

.field private final running:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private vibrationHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;


# direct methods
.method public static synthetic $r8$lambda$kIlZ4IoOK1ucaz_KdAWszTNOcO4(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;)V
    .locals 0

    invoke-static {p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->run$lambda$0(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;)V

    return-void
.end method

.method public constructor <init>(Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;)V
    .locals 2

    const-string/jumbo v0, "transport"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;-><init>(Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;Ljava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;",
            "Ljava/util/Set<",
            "+",
            "Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;",
            ">;)V"
        }
    .end annotation

    const-string/jumbo v0, "transport"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "capabilities"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 29
    new-instance v0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    invoke-direct {v0, p1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;-><init>(Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;)V

    iput-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    .line 30
    new-instance p1, Ljava/util/HashSet;

    check-cast p2, Ljava/util/Collection;

    invoke-direct {p1, p2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->capabilities:Ljava/util/HashSet;

    return-void
.end method

.method public synthetic constructor <init>(Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;Ljava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    .line 26
    invoke-static {}, Lkotlin/collections/SetsKt;->emptySet()Ljava/util/Set;

    move-result-object p2

    .line 24
    :cond_0
    invoke-direct {p0, p1, p2}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;-><init>(Ltop/fifthlight/touchcontroller/proxy/client/MessageTransport;Ljava/util/Set;)V

    return-void
.end method

.method private static final run$lambda$0(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;)V
    .locals 2

    .line 84
    :cond_0
    :goto_0
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->receive()Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 86
    :cond_1
    instance-of v1, v0, Ltop/fifthlight/touchcontroller/proxy/message/VibrateMessage;

    if-eqz v1, :cond_2

    iget-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->vibrationHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;

    if-eqz v1, :cond_0

    check-cast v0, Ltop/fifthlight/touchcontroller/proxy/message/VibrateMessage;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/VibrateMessage;->getKind()Ltop/fifthlight/touchcontroller/proxy/message/VibrateMessage$Kind;

    move-result-object v0

    invoke-interface {v1, v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;->vibrate(Ltop/fifthlight/touchcontroller/proxy/message/VibrateMessage$Kind;)V

    goto :goto_0

    .line 87
    :cond_2
    instance-of v1, v0, Ltop/fifthlight/touchcontroller/proxy/message/InitializeMessage;

    if-eqz v1, :cond_3

    invoke-direct {p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->sendCapabilities()V

    goto :goto_0

    .line 88
    :cond_3
    instance-of v1, v0, Ltop/fifthlight/touchcontroller/proxy/message/InputStatusMessage;

    if-eqz v1, :cond_4

    .line 89
    iget-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->inputHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;

    if-eqz v1, :cond_0

    check-cast v0, Ltop/fifthlight/touchcontroller/proxy/message/InputStatusMessage;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/InputStatusMessage;->getStatus()Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object v0

    invoke-interface {v1, v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;->updateState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    goto :goto_0

    .line 91
    :cond_4
    instance-of v1, v0, Ltop/fifthlight/touchcontroller/proxy/message/InputCursorMessage;

    if-eqz v1, :cond_5

    .line 92
    iget-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->inputHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;

    if-eqz v1, :cond_0

    check-cast v0, Ltop/fifthlight/touchcontroller/proxy/message/InputCursorMessage;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/InputCursorMessage;->getCursorRect()Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    move-result-object v0

    invoke-interface {v1, v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;->updateCursor(Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V

    goto :goto_0

    .line 94
    :cond_5
    instance-of v1, v0, Ltop/fifthlight/touchcontroller/proxy/message/InputAreaMessage;

    if-eqz v1, :cond_6

    .line 95
    iget-object v1, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->inputHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;

    if-eqz v1, :cond_0

    check-cast v0, Ltop/fifthlight/touchcontroller/proxy/message/InputAreaMessage;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/InputAreaMessage;->getInputAreaRect()Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    move-result-object v0

    invoke-interface {v1, v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;->updateArea(Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V

    goto :goto_0

    .line 97
    :cond_6
    instance-of v1, v0, Ltop/fifthlight/touchcontroller/proxy/message/KeyboardShowMessage;

    if-eqz v1, :cond_0

    .line 98
    check-cast v0, Ltop/fifthlight/touchcontroller/proxy/message/KeyboardShowMessage;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/message/KeyboardShowMessage;->getShow()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 99
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->keyboardShowHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;->showKeyboard()V

    goto :goto_0

    .line 101
    :cond_7
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->keyboardShowHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;->hideKeyboard()V

    goto :goto_0
.end method

.method private final sendCapabilities()V
    .locals 5

    .line 141
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->capabilities:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, "iterator(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;

    .line 142
    iget-object v2, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    new-instance v3, Ltop/fifthlight/touchcontroller/proxy/message/CapabilityMessage;

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;->getId()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    invoke-direct {v3, v1, v4}, Ltop/fifthlight/touchcontroller/proxy/message/CapabilityMessage;-><init>(Ljava/lang/String;Z)V

    check-cast v3, Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;

    invoke-virtual {v2, v3}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->send(Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private final updateCapabilities(Ljava/util/Set;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "+",
            "Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;",
            ">;)V"
        }
    .end annotation

    .line 147
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->capabilities:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-string v1, "iterator(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;

    .line 148
    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 149
    iget-object v2, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    new-instance v3, Ltop/fifthlight/touchcontroller/proxy/message/CapabilityMessage;

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;->getId()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4}, Ltop/fifthlight/touchcontroller/proxy/message/CapabilityMessage;-><init>(Ljava/lang/String;Z)V

    check-cast v3, Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;

    invoke-virtual {v2, v3}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->send(Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;)V

    goto :goto_0

    .line 152
    :cond_1
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;

    .line 153
    iget-object v2, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->capabilities:Ljava/util/HashSet;

    invoke-virtual {v2, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 154
    iget-object v2, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    new-instance v3, Ltop/fifthlight/touchcontroller/proxy/message/CapabilityMessage;

    invoke-virtual {v1}, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;->getId()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    invoke-direct {v3, v1, v4}, Ltop/fifthlight/touchcontroller/proxy/message/CapabilityMessage;-><init>(Ljava/lang/String;Z)V

    check-cast v3, Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;

    invoke-virtual {v2, v3}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->send(Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;)V

    goto :goto_1

    .line 157
    :cond_3
    new-instance v0, Ljava/util/HashSet;

    check-cast p1, Ljava/util/Collection;

    invoke-direct {v0, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->capabilities:Ljava/util/HashSet;

    return-void
.end method


# virtual methods
.method public final addPointer(IFF)V
    .locals 2

    .line 121
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    new-instance v1, Ltop/fifthlight/touchcontroller/proxy/message/AddPointerMessage;

    invoke-direct {v1, p1, p2, p3}, Ltop/fifthlight/touchcontroller/proxy/message/AddPointerMessage;-><init>(IFF)V

    check-cast v1, Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;

    invoke-virtual {v0, v1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->send(Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;)V

    return-void
.end method

.method public final clearPointer()V
    .locals 2

    .line 137
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    sget-object v1, Ltop/fifthlight/touchcontroller/proxy/message/ClearPointerMessage;->INSTANCE:Ltop/fifthlight/touchcontroller/proxy/message/ClearPointerMessage;

    check-cast v1, Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;

    invoke-virtual {v0, v1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->send(Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 173
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->close()V

    return-void
.end method

.method public final getInputHandler()Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;
    .locals 1

    .line 61
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->inputHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;

    return-object v0
.end method

.method public final getKeyboardShowHandler()Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;
    .locals 1

    .line 74
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->keyboardShowHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;

    return-object v0
.end method

.method public final getVibrationHandler()Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;
    .locals 1

    .line 47
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->vibrationHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;

    return-object v0
.end method

.method public final removePointer(I)V
    .locals 2

    .line 130
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    new-instance v1, Ltop/fifthlight/touchcontroller/proxy/message/RemovePointerMessage;

    invoke-direct {v1, p1}, Ltop/fifthlight/touchcontroller/proxy/message/RemovePointerMessage;-><init>(I)V

    check-cast v1, Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;

    invoke-virtual {v0, v1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->send(Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;)V

    return-void
.end method

.method public final run()V
    .locals 3

    .line 80
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->running:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    invoke-virtual {v0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->run()V

    .line 82
    new-instance v0, Ljava/lang/Thread;

    .line 109
    new-instance v1, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$$ExternalSyntheticLambda0;-><init>(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;)V

    .line 82
    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 109
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public final setInputHandler(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;)V
    .locals 0

    .line 61
    iput-object p1, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->inputHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$InputHandler;

    return-void
.end method

.method public final setKeyboardShowHandler(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;)V
    .locals 0

    .line 74
    iput-object p1, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->keyboardShowHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$KeyboardShowHandler;

    return-void
.end method

.method public final setVibrationHandler(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;)V
    .locals 0

    .line 47
    iput-object p1, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->vibrationHandler:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;

    return-void
.end method

.method public final updateTextInputState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V
    .locals 2

    const-string v0, "newState"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 166
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->capabilities:Ljava/util/HashSet;

    sget-object v1, Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;->TEXT_STATUS:Ltop/fifthlight/touchcontroller/proxy/client/PlatformCapability;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 169
    :cond_0
    iget-object v0, p0, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->messageClient:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;

    new-instance v1, Ltop/fifthlight/touchcontroller/proxy/message/InputStatusMessage;

    invoke-direct {v1, p1}, Ltop/fifthlight/touchcontroller/proxy/message/InputStatusMessage;-><init>(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    check-cast v1, Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;

    invoke-virtual {v0, v1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyMessageClient;->send(Ltop/fifthlight/touchcontroller/proxy/message/ProxyMessage;)V

    return-void
.end method
