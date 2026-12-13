.class Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper$1;
.super Ljava/lang/Object;
.source "ProgressKeeper.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->waitUntilDone(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 88
    iput-object p1, p0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper$1;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onUpdateTaskCount(I)V
    .locals 0

    if-nez p1, :cond_0

    .line 92
    iget-object p1, p0, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper$1;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 93
    invoke-static {p0}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->removeTaskCountListener(Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;)V

    :cond_0
    return-void
.end method
