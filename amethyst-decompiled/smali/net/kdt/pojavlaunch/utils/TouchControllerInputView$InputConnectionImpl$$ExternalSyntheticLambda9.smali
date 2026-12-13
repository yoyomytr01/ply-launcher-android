.class public final synthetic Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

.field public final synthetic f$1:Ljava/lang/CharSequence;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;Ljava/lang/CharSequence;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;->f$1:Ljava/lang/CharSequence;

    iput p3, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;->f$2:I

    return-void
.end method


# virtual methods
.method public final update(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 3

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;->f$1:Ljava/lang/CharSequence;

    iget v2, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda9;->f$2:I

    invoke-virtual {v0, v1, v2, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->lambda$commitText$0$net-kdt-pojavlaunch-utils-TouchControllerInputView$InputConnectionImpl(Ljava/lang/CharSequence;ILtop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p1

    return-object p1
.end method
