.class public final synthetic Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

    iput p2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda2;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda2;->f$0:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

    iget v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda2;->f$1:I

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->lambda$notifyProgress$3(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;I)V

    return-void
.end method
