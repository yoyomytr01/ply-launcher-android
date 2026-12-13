.class public final Lnet/kdt/pojavlaunch/extra/ExtraCore;
.super Ljava/lang/Object;
.source "ExtraCore.java"


# static fields
.field private static volatile sExtraCoreSingleton:Lnet/kdt/pojavlaunch/extra/ExtraCore;


# instance fields
.field private final mListenerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/concurrent/ConcurrentLinkedQueue<",
            "Ljava/lang/ref/WeakReference<",
            "Lnet/kdt/pojavlaunch/extra/ExtraListener;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private final mValueMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mValueMap:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    return-void
.end method

.method public static addExtraListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V
    .locals 2

    .line 98
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v0, :cond_0

    .line 101
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 102
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v1

    iget-object v1, v1, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    :cond_0
    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static consumeValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 82
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mValueMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 83
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v1

    iget-object v1, v1, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mValueMap:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private static getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;
    .locals 2

    .line 31
    sget-object v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->sExtraCoreSingleton:Lnet/kdt/pojavlaunch/extra/ExtraCore;

    if-nez v0, :cond_1

    .line 32
    const-class v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;

    monitor-enter v0

    .line 33
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/extra/ExtraCore;->sExtraCoreSingleton:Lnet/kdt/pojavlaunch/extra/ExtraCore;

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Lnet/kdt/pojavlaunch/extra/ExtraCore;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/extra/ExtraCore;-><init>()V

    sput-object v1, Lnet/kdt/pojavlaunch/extra/ExtraCore;->sExtraCoreSingleton:Lnet/kdt/pojavlaunch/extra/ExtraCore;

    .line 36
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 38
    :cond_1
    :goto_0
    sget-object v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->sExtraCoreSingleton:Lnet/kdt/pojavlaunch/extra/ExtraCore;

    return-object v0
.end method

.method public static getValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 67
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mValueMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static getValue(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 72
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mValueMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    move-object p1, p0

    :cond_0
    return-object p1
.end method

.method public static removeAllExtraListeners()V
    .locals 1

    .line 152
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public static removeAllExtraListenersFromValue(Ljava/lang/String;)V
    .locals 2

    .line 138
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v0, :cond_0

    .line 141
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 142
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v1

    iget-object v1, v1, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    return-void
.end method

.method public static removeAllValues()V
    .locals 1

    .line 89
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mValueMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public static removeExtraListenerFromValue(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V
    .locals 3

    .line 116
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v0, :cond_0

    .line 119
    new-instance v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 120
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v1

    iget-object v1, v1, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    invoke-interface {v1, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    :cond_0
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    .line 125
    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/extra/ExtraListener;

    if-eqz v2, :cond_2

    if-ne v2, p1, :cond_1

    .line 128
    :cond_2
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-void
.end method

.method public static removeValue(Ljava/lang/String;)V
    .locals 1

    .line 78
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mValueMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static setValue(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 4

    if-eqz p1, :cond_4

    if-nez p0, :cond_0

    goto :goto_1

    .line 49
    :cond_0
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mValueMap:Ljava/util/Map;

    invoke-interface {v0, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    invoke-static {}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->getInstance()Lnet/kdt/pojavlaunch/extra/ExtraCore;

    move-result-object v0

    iget-object v0, v0, Lnet/kdt/pojavlaunch/extra/ExtraCore;->mListenerMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/ConcurrentLinkedQueue;

    if-nez v0, :cond_1

    return-void

    .line 52
    :cond_1
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    .line 53
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_3

    .line 54
    invoke-virtual {v0, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 59
    :cond_3
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-interface {v3, p0, p1}, Lnet/kdt/pojavlaunch/extra/ExtraListener;->onValueSet(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 60
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/extra/ExtraListener;

    invoke-static {p0, v2}, Lnet/kdt/pojavlaunch/extra/ExtraCore;->removeExtraListenerFromValue(Ljava/lang/String;Lnet/kdt/pojavlaunch/extra/ExtraListener;)V

    goto :goto_0

    :cond_4
    :goto_1
    return-void
.end method
