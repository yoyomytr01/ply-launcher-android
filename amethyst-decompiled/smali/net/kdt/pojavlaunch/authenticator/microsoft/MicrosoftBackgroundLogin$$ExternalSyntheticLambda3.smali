.class public final synthetic Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

.field public final synthetic f$2:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

.field public final synthetic f$3:Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;->f$0:Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;->f$1:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

    iput-object p3, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;->f$2:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

    iput-object p4, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;->f$3:Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;->f$0:Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;->f$1:Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;

    iget-object v2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;->f$2:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

    iget-object v3, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda3;->f$3:Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;

    invoke-virtual {v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->lambda$performLogin$2$net-kdt-pojavlaunch-authenticator-microsoft-MicrosoftBackgroundLogin(Lnet/kdt/pojavlaunch/authenticator/listener/ProgressListener;Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/authenticator/listener/ErrorListener;)V

    return-void
.end method
