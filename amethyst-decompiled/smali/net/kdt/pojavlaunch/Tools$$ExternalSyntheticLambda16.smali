.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/Logger$eventLogListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Thread;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Thread;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda16;->f$0:Ljava/lang/Thread;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda16;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onEventLogged(Ljava/lang/String;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda16;->f$0:Ljava/lang/Thread;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda16;->f$1:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lnet/kdt/pojavlaunch/Tools;->lambda$startControllableMitigation$10(Ljava/lang/Thread;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
