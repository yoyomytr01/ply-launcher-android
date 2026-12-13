.class public Lnet/kdt/pojavlaunch/AWTInputBridge;
.super Ljava/lang/Object;
.source "AWTInputBridge.java"


# static fields
.field public static final EVENT_TYPE_CHAR:I = 0x3e8

.field public static final EVENT_TYPE_CURSOR_POS:I = 0x3eb

.field public static final EVENT_TYPE_KEY:I = 0x3ed

.field public static final EVENT_TYPE_MOUSE_BUTTON:I = 0x3ee


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    const-string v0, "pojavexec_awt"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native nativeClipboardReceived(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public static native nativeMoveWindow(II)V
.end method

.method public static native nativeSendData(IIIII)V
.end method

.method public static sendChar(C)V
    .locals 2

    const/16 v0, 0x3e8

    const/4 v1, 0x0

    .line 21
    invoke-static {v0, p0, v1, v1, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeSendData(IIIII)V

    return-void
.end method

.method public static sendKey(CI)V
    .locals 3

    const/16 v0, 0x3ed

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 11
    invoke-static {v0, p0, p1, v1, v2}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeSendData(IIIII)V

    .line 12
    invoke-static {v0, p0, p1, v2, v2}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeSendData(IIIII)V

    return-void
.end method

.method public static sendKey(CII)V
    .locals 2

    const/16 v0, 0x3ed

    const/4 v1, 0x0

    .line 17
    invoke-static {v0, p0, p1, p2, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeSendData(IIIII)V

    return-void
.end method

.method public static sendMousePos(II)V
    .locals 2

    const/16 v0, 0x3eb

    const/4 v1, 0x0

    .line 34
    invoke-static {v0, p0, p1, v1, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeSendData(IIIII)V

    return-void
.end method

.method public static sendMousePress(I)V
    .locals 1

    const/4 v0, 0x1

    .line 29
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendMousePress(IZ)V

    const/4 v0, 0x0

    .line 30
    invoke-static {p0, v0}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendMousePress(IZ)V

    return-void
.end method

.method public static sendMousePress(IZ)V
    .locals 2

    const/16 v0, 0x3ee

    const/4 v1, 0x0

    .line 25
    invoke-static {v0, p0, p1, v1, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->nativeSendData(IIIII)V

    return-void
.end method
