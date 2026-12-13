.class Lnet/kdt/pojavlaunch/MainActivity$2;
.super Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/MainActivity;->openQuickSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/MainActivity;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/MainActivity;Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 532
    iput-object p1, p0, Lnet/kdt/pojavlaunch/MainActivity$2;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-direct {p0, p2, p3}, Lnet/kdt/pojavlaunch/prefs/QuickSettingSideDialog;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;)V

    return-void
.end method


# virtual methods
.method public onGyroStateChanged()V
    .locals 1

    .line 541
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity$2;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/MainActivity;->access$500(Lnet/kdt/pojavlaunch/MainActivity;)Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->updateOrientation()V

    .line 542
    sget-boolean v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_ENABLE_GYRO:Z

    if-eqz v0, :cond_0

    .line 543
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity$2;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/MainActivity;->access$500(Lnet/kdt/pojavlaunch/MainActivity;)Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->enable()V

    goto :goto_0

    .line 545
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity$2;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/MainActivity;->access$500(Lnet/kdt/pojavlaunch/MainActivity;)Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->disable()V

    :goto_0
    return-void
.end method

.method public onResolutionChanged()V
    .locals 1

    .line 535
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity$2;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/MainActivity;->access$300(Lnet/kdt/pojavlaunch/MainActivity;)Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->refreshSize()V

    .line 536
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MainActivity$2;->this$0:Lnet/kdt/pojavlaunch/MainActivity;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/MainActivity;->access$400(Lnet/kdt/pojavlaunch/MainActivity;)Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;

    move-result-object v0

    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/HotbarView;->onResolutionChanged()V

    return-void
.end method
