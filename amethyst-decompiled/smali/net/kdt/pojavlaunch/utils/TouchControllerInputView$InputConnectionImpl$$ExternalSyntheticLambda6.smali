.class public final synthetic Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$TextInputStateUpdater;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda6;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    return-void
.end method


# virtual methods
.method public final update(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl$$ExternalSyntheticLambda6;->f$0:Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;

    invoke-virtual {v0, p1}, Lnet/kdt/pojavlaunch/utils/TouchControllerInputView$InputConnectionImpl;->lambda$performContextMenuAction$4$net-kdt-pojavlaunch-utils-TouchControllerInputView$InputConnectionImpl(Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;)Ltop/fifthlight/touchcontroller/proxy/message/input/TextInputState;

    move-result-object p1

    return-object p1
.end method
