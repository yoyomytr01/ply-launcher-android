.class Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;
.super Landroid/view/OrientationEventListener;
.source "GyroControl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "OrientationCorrectionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;


# direct methods
.method public constructor <init>(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 208
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    const/4 p1, 0x3

    .line 209
    invoke-direct {p0, p2, p1}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public onOrientationChanged(I)V
    .locals 9

    .line 216
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$000(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    return-void

    .line 224
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$100(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;)I

    move-result v0

    const/16 v1, 0x87

    const/16 v2, 0x2d

    const/16 v3, 0xe1

    const/16 v4, 0x13b

    const/4 v5, 0x1

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, -0x40800000    # -1.0f

    if-eqz v0, :cond_4

    if-eq v0, v5, :cond_2

    const/4 v8, 0x2

    if-eq v0, v8, :cond_4

    const/4 v5, 0x3

    if-eq v0, v5, :cond_2

    goto :goto_0

    .line 227
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    const/4 v5, 0x0

    invoke-static {v0, v5}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$202(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;Z)Z

    if-ge v3, p1, :cond_3

    if-ge p1, v4, :cond_3

    .line 229
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v7}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$302(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    .line 230
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v6}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$402(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    goto :goto_0

    :cond_3
    if-ge v2, p1, :cond_8

    if-ge p1, v1, :cond_8

    .line 232
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v6}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$302(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    .line 233
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v7}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$402(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    goto :goto_0

    .line 239
    :cond_4
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {v0, v5}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$202(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;Z)Z

    if-ge v4, p1, :cond_5

    const/16 v0, 0x168

    if-le p1, v0, :cond_6

    :cond_5
    if-ge p1, v2, :cond_7

    .line 241
    :cond_6
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v6}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$302(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    .line 242
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v6}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$402(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    goto :goto_0

    :cond_7
    if-ge v1, p1, :cond_8

    if-ge p1, v3, :cond_8

    .line 244
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v7}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$302(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    .line 245
    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v7}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$402(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    .line 250
    :cond_8
    :goto_0
    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_X:Z

    if-eqz p1, :cond_9

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v7}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$332(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    .line 251
    :cond_9
    sget-boolean p1, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_GYRO_INVERT_Y:Z

    if-eqz p1, :cond_a

    iget-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl$OrientationCorrectionListener;->this$0:Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;

    invoke-static {p1, v7}, Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;->access$432(Lnet/kdt/pojavlaunch/customcontrols/mouse/GyroControl;F)F

    :cond_a
    return-void
.end method
