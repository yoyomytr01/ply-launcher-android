.class public final synthetic Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

.field public final synthetic f$1:Ljava/lang/CharSequence;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;Ljava/lang/CharSequence;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda7;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda7;->f$1:Ljava/lang/CharSequence;

    return-void
.end method


# virtual methods
.method public final update(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda7;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda7;->f$1:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->lambda$performContextMenuAction$5$net-kdt-pojavlaunch-utils-TouchControllerInputView$InputConnectionImpl(Ljava/lang/CharSequence;Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p1

    return-object p1
.end method
