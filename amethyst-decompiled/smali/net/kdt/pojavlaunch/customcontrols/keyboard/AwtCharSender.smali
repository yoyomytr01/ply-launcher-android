.class public Lnet/kdt/pojavlaunch/customcontrols/keyboard/AwtCharSender;
.super Ljava/lang/Object;
.source "AwtCharSender.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/keyboard/CharacterSenderStrategy;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public sendBackspace()V
    .locals 2

    const/16 v0, 0x20

    const/16 v1, 0x8

    .line 10
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendKey(CI)V

    return-void
.end method

.method public sendChar(C)V
    .locals 0

    .line 20
    invoke-static {p1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendChar(C)V

    return-void
.end method

.method public sendEnter()V
    .locals 2

    const/16 v0, 0x20

    const/16 v1, 0xa

    .line 15
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/AWTInputBridge;->sendKey(CI)V

    return-void
.end method
