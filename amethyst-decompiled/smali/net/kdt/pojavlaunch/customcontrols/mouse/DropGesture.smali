.class public Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;
.super Ljava/lang/Object;
.source "DropGesture.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private mActive:Z

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/os/Handler;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->mHandler:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    const/4 v0, 0x0

    .line 26
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->mActive:Z

    .line 27
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public run()V
    .locals 3

    .line 32
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->mActive:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v0, 0x51

    .line 33
    invoke-static {v0}, Lorg/lwjgl/glfw/CallbackBridge;->sendKeyPress(I)V

    .line 34
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->mHandler:Landroid/os/Handler;

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public submit()V
    .locals 3

    .line 19
    iget-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->mActive:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 20
    iput-boolean v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->mActive:Z

    .line 21
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/DropGesture;->mHandler:Landroid/os/Handler;

    sget v1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_LONGPRESS_TRIGGER:I

    int-to-long v1, v1

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
