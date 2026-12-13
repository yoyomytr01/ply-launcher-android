.class public final synthetic Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;


# instance fields
.field public final synthetic f$0:Ljava/lang/CharSequence;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/CharSequence;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda11;->f$0:Ljava/lang/CharSequence;

    iput p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda11;->f$1:I

    return-void
.end method


# virtual methods
.method public final update(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda11;->f$0:Ljava/lang/CharSequence;

    iget v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda11;->f$1:I

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->lambda$setComposingText$7(Ljava/lang/CharSequence;ILtop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p1

    return-object p1
.end method
