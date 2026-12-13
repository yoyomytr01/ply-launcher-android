.class public final synthetic Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

.field public final synthetic f$1:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda8;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda8;->f$1:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda8;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$$ExternalSyntheticLambda8;->f$1:Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView;->lambda$updateCursor$1$net-kdt-pojavlaunch-utils-TouchControllerInputView(Ltop/fifthlight/touchcontroller/proxy/message/FloatRect;)V

    return-void
.end method
