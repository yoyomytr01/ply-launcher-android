.class Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;
.super Ljava/lang/Object;
.source "FabriclikeInstallFragment.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/SelfReferencingFuture$FutureInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LoadLoaderVersionsTask"
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 218
    iput-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private onFinished(Ljava/util/concurrent/Future;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;)V"
        }
    .end annotation

    .line 231
    new-instance v0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;Ljava/util/concurrent/Future;)V

    invoke-static {v0}, Lnet/kdt/pojavlaunch/Tools;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onFinished$0$net-kdt-pojavlaunch-fragments-FabriclikeInstallFragment$LoadLoaderVersionsTask(Ljava/util/concurrent/Future;)V
    .locals 0

    .line 232
    invoke-interface {p1}, Ljava/util/concurrent/Future;->isCancelled()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 233
    :cond_0
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$600(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    .line 234
    iget-object p1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$700(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)V

    return-void
.end method

.method public run(Ljava/util/concurrent/Future;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Future<",
            "*>;)V"
        }
    .end annotation

    .line 221
    const-string v0, "LoadLoaderVersions"

    const-string v1, "Starting..."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    :try_start_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$400(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;

    move-result-object v1

    iget-object v2, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {v2}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$100(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/FabriclikeUtils;->downloadLoaderVersions(Ljava/lang/String;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    move-result-object v1

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$302(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    .line 224
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$300(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;)[Lnet/kdt/pojavlaunch/modloaders/FabricVersion;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->onFinished(Ljava/util/concurrent/Future;)V

    goto :goto_0

    .line 225
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$500(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/util/concurrent/Future;Ljava/lang/Exception;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 227
    iget-object v1, p0, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment$LoadLoaderVersionsTask;->this$0:Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;

    invoke-static {v1, p1, v0}, Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;->access$500(Lnet/kdt/pojavlaunch/fragments/FabriclikeInstallFragment;Ljava/util/concurrent/Future;Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method
