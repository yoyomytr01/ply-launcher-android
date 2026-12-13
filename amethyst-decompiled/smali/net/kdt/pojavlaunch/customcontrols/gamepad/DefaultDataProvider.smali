.class public Lnet/kdt/pojavlaunch/customcontrols/gamepad/DefaultDataProvider;
.super Ljava/lang/Object;
.source "DefaultDataProvider.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadDataProvider;


# static fields
.field public static final INSTANCE:Lnet/kdt/pojavlaunch/customcontrols/gamepad/DefaultDataProvider;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/DefaultDataProvider;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/DefaultDataProvider;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/customcontrols/gamepad/DefaultDataProvider;->INSTANCE:Lnet/kdt/pojavlaunch/customcontrols/gamepad/DefaultDataProvider;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public attachGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V
    .locals 0

    .line 31
    invoke-static {p1}, Lorg/lwjgl/glfw/CallbackBridge;->addGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method public detachGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V
    .locals 0

    .line 36
    invoke-static {p1}, Lorg/lwjgl/glfw/CallbackBridge;->removeGrabListener(Lnet/kdt/pojavlaunch/GrabListener;)V

    return-void
.end method

.method public getGameMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 1

    .line 15
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->getGameMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    return-object v0
.end method

.method public getMenuMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;
    .locals 1

    .line 21
    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMapStore;->getMenuMap()Lnet/kdt/pojavlaunch/customcontrols/gamepad/GamepadMap;

    move-result-object v0

    return-object v0
.end method

.method public isGrabbing()Z
    .locals 1

    .line 26
    invoke-static {}, Lorg/lwjgl/glfw/CallbackBridge;->isGrabbing()Z

    move-result v0

    return v0
.end method
