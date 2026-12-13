.class public final synthetic Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

.field public final synthetic f$1:Lnet/kdt/pojavlaunch/value/MinecraftAccount;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin$$ExternalSyntheticLambda0;->f$1:Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/authenticator/microsoft/MicrosoftBackgroundLogin;->lambda$performLogin$0(Lnet/kdt/pojavlaunch/authenticator/listener/DoneListener;Lnet/kdt/pojavlaunch/value/MinecraftAccount;)V

    return-void
.end method
