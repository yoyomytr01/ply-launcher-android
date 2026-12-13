.class public final synthetic Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$StateChangedListener;


# instance fields
.field public final synthetic f$0:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;


# direct methods
.method public synthetic constructor <init>(Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda5;->f$0:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda5;->f$0:Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;

    invoke-virtual {v0, p1}, Ltop/fifthlight/touchcontroller/proxy/client/LauncherProxyClient;->updateTextInputState(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    return-void
.end method
