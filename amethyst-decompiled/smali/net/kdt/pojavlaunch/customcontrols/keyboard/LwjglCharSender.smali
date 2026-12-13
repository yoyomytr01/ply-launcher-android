.class public Lnet/kdt/pojavlaunch/customcontrols/keyboard/LwjglCharSender;
.super Ljava/lang/Object;
.source "LwjglCharSender.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public sendBackspace()V
    .locals 4

    const/4 v0, 0x1

    const/16 v1, 0x103

    const/16 v2, 0x8

    const/4 v3, 0x0

    .line 13
    invoke-static {v1, v2, v3, v3, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeycode(ICIIZ)V

    .line 14
    invoke-static {v1, v2, v3, v3, v3}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeycode(ICIIZ)V

    return-void
.end method

.method public sendChar(C)V
    .locals 1

    const/4 v0, 0x0

    .line 24
    invoke-static {p1, v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendChar(CI)V

    return-void
.end method

.method public sendEnter()V
    .locals 1

    const/16 v0, 0x101

    .line 19
    invoke-static {v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(I)V

    return-void
.end method
