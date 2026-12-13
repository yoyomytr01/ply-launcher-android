.class public Lnet/kdt/pojavlaunch/Logger;
.super Ljava/lang/Object;
.source "Logger.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/Logger$eventLogListener;
    }
.end annotation


# static fields
.field private static final logListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lnet/kdt/pojavlaunch/Logger$eventLogListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$NbH269oSd13C6ayeAMDXajiHUCE(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->onEventLogged(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 12
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/Logger;->logListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V
    .locals 2

    .line 22
    sget-object v0, Lnet/kdt/pojavlaunch/Logger;->logListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v1

    .line 23
    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_0

    .line 24
    new-instance p0, Lnet/kdt/pojavlaunch/Logger$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lnet/kdt/pojavlaunch/Logger$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->setLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    :cond_0
    return-void
.end method

.method public static native appendToLog(Ljava/lang/String;)V
.end method

.method public static native begin(Ljava/lang/String;)V
.end method

.method private static onEventLogged(Ljava/lang/String;)V
    .locals 2

    .line 38
    sget-object v0, Lnet/kdt/pojavlaunch/Logger;->logListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/Logger$eventLogListener;

    .line 39
    invoke-interface {v1, p0}, Lnet/kdt/pojavlaunch/Logger$eventLogListener;->onEventLogged(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static removeLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V
    .locals 1

    .line 29
    sget-object v0, Lnet/kdt/pojavlaunch/Logger;->logListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 30
    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    .line 33
    invoke-static {p0}, Lnet/kdt/pojavlaunch/Logger;->setLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V

    :cond_0
    return-void
.end method

.method private static native setLogListener(Lnet/kdt/pojavlaunch/Logger$eventLogListener;)V
.end method
