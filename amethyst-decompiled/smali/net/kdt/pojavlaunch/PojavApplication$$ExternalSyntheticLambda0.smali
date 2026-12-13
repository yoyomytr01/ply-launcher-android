.class public final synthetic Lnet/kdt/pojavlaunch/PojavApplication$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/PojavApplication;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/PojavApplication;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/PojavApplication$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/PojavApplication;

    return-void
.end method


# virtual methods
.method public final uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/PojavApplication$$ExternalSyntheticLambda0;->f$0:Lnet/kdt/pojavlaunch/PojavApplication;

    invoke-virtual {v0, p1, p2}, Lnet/kdt/pojavlaunch/PojavApplication;->lambda$onCreate$0$net-kdt-pojavlaunch-PojavApplication(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    return-void
.end method
