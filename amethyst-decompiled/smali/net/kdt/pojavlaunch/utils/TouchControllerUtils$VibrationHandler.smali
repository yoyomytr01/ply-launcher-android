.class Lnet/kdt/pojavlaunch/utils/TouchControllerUtils$VibrationHandler;
.super Ljava/lang/Object;
.source "TouchControllerUtils.java"

# interfaces
.implements Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient$VibrationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/utils/TouchControllerUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "VibrationHandler"
.end annotation


# instance fields
.field private final vibrator:Landroid/os/Vibrator;


# direct methods
.method public constructor <init>(Landroid/os/Vibrator;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils$VibrationHandler;->vibrator:Landroid/os/Vibrator;

    return-void
.end method


# virtual methods
.method public vibrate(Ltop/fifthlight/touchcontroller/proxy/message/VibrateMessage$Kind;)V
    .locals 2

    .line 43
    iget-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerUtils$VibrationHandler;->vibrator:Landroid/os/Vibrator;

    sget v0, Lnet/kdt/pojavlaunch/prefs/LauncherPreferences;->PREF_TOUCHCONTROLLER_VIBRATE_LENGTH:I

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Vibrator;->vibrate(J)V

    return-void
.end method
