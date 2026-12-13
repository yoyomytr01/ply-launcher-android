.class public final synthetic Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

.field public final synthetic f$1:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda6;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda6;->f$1:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda6;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda6;->f$1:Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->lambda$updateState$0$net-kdt-pojavlaunch-utils-TouchControllerInputView(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)V

    return-void
.end method
