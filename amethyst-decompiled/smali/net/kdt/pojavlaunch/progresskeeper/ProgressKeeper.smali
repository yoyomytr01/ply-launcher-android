.class public Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;
.super Ljava/lang/Object;
.source "ProgressKeeper.java"


# static fields
.field private static final sProgressListeners:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final sProgressStates:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;",
            ">;"
        }
    .end annotation
.end field

.field private static final sTaskCountListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 8
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressListeners:Ljava/util/HashMap;

    .line 9
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressStates:Ljava/util/HashMap;

    .line 10
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sTaskCountListeners:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized addListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;)V
    .locals 4

    const-class v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;

    monitor-enter v0

    .line 47
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressStates:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;

    if-eqz v1, :cond_1

    .line 48
    iget v2, v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;->resid:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    iget v2, v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;->progress:I

    if-eq v2, v3, :cond_1

    .line 49
    :cond_0
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;->onProgressStarted()V

    .line 50
    iget v2, v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;->progress:I

    iget v3, v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;->resid:I

    iget-object v1, v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;->varArg:[Ljava/lang/Object;

    invoke-interface {p1, v2, v3, v1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;->onProgressUpdated(II[Ljava/lang/Object;)V

    goto :goto_0

    .line 52
    :cond_1
    invoke-interface {p1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;->onProgressEnded()V

    .line 54
    :goto_0
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressListeners:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_2

    .line 55
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    :cond_2
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized addTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V
    .locals 3

    const-class v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;

    monitor-enter v0

    .line 65
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressStates:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    invoke-interface {p0, v1}, Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;->onUpdateTaskCount(I)V

    .line 66
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sTaskCountListeners:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized addTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;Z)V
    .locals 2

    const-class v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;

    monitor-enter v0

    if-eqz p1, :cond_0

    .line 69
    :try_start_0
    sget-object p1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressStates:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->size()I

    move-result p1

    invoke-interface {p0, p1}, Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;->onUpdateTaskCount(I)V

    .line 70
    :cond_0
    sget-object p1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sTaskCountListeners:Ljava/util/List;

    invoke-interface {p1, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 71
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized getTaskCount()I
    .locals 2

    const-class v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;

    monitor-enter v0

    .line 101
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressStates:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static hasOngoingTasks()Z
    .locals 1

    .line 105
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->getTaskCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static declared-synchronized removeListener(Ljava/lang/String;Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;)V
    .locals 2

    const-class v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;

    monitor-enter v0

    .line 60
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressListeners:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_0

    .line 61
    invoke-interface {p0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized removeTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V
    .locals 2

    const-class v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sTaskCountListeners:Ljava/util/List;

    invoke-interface {v1, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static varargs declared-synchronized submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V
    .locals 7

    const-class v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;

    monitor-enter v0

    .line 13
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressStates:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    const/4 v6, -0x1

    if-ne p2, v6, :cond_1

    if-ne p1, v6, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_2

    .line 18
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->updateTaskCount()V

    goto :goto_2

    :cond_2
    if-eqz v5, :cond_3

    .line 21
    new-instance v2, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;-><init>()V

    invoke-virtual {v1, p0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->updateTaskCount()V

    :cond_3
    move v4, v5

    :goto_2
    if-eqz v2, :cond_4

    .line 25
    iput p1, v2, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;->progress:I

    .line 26
    iput p2, v2, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;->resid:I

    .line 27
    iput-object p3, v2, Lnet/kdt/pojavlaunch/progresskeeper/ProgressState;->varArg:[Ljava/lang/Object;

    .line 30
    :cond_4
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressListeners:Ljava/util/HashMap;

    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    if-eqz p0, :cond_7

    .line 32
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;

    if-eqz v4, :cond_5

    .line 33
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;->onProgressStarted()V

    goto :goto_3

    :cond_5
    if-eqz v3, :cond_6

    .line 34
    invoke-interface {v1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;->onProgressEnded()V

    goto :goto_3

    .line 35
    :cond_6
    invoke-interface {v1, p1, p2, p3}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressListener;->onProgressUpdated(II[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    .line 37
    :cond_7
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static declared-synchronized updateTaskCount()V
    .locals 4

    const-class v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;

    monitor-enter v0

    .line 40
    :try_start_0
    sget-object v1, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sProgressStates:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    .line 41
    sget-object v2, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->sTaskCountListeners:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;

    .line 42
    invoke-interface {v3, v1}, Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;->onUpdateTaskCount(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 44
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static waitUntilDone(Ljava/lang/Runnable;)V
    .locals 1

    .line 84
    invoke-static {}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->getTaskCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 85
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 88
    :cond_0
    new-instance v0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper$1;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper$1;-><init>(Ljava/lang/Runnable;)V

    .line 97
    invoke-static {v0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->addTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    return-void
.end method
